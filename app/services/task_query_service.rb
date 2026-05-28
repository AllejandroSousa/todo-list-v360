class TaskQueryService
  def initialize(user, query_string)
    @user = user
    @query_string = query_string.to_s.downcase.strip
  end

  def execute
    or_groups = @query_string.split('|').map(&:strip).reject(&:blank?)
    
    return @user.tasks.none if or_groups.empty?
    
    relations = or_groups.map do |group|
      parse_and_group(group)
    end
    
    relations.reduce { |combined, relation| combined.or(relation) }
  end

  private

  def parse_and_group(group_string)
    conditions = group_string.split('&').map(&:strip).reject(&:blank?)
    
    base_query = @user.tasks.left_outer_joins(:labels).distinct
    
    conditions.each do |condition|
      base_query = apply_condition(base_query, condition)
    end
    
    base_query
  end

  def apply_condition(query, condition)
    case condition
    when "today"
      query.where(due_date: Date.today.beginning_of_day..Date.today.end_of_day)
    when "tomorrow"
      query.where(due_date: Date.tomorrow.beginning_of_day..Date.tomorrow.end_of_day)
    when "upcoming"
      query.where("due_date > ?", Date.today.end_of_day)
    when "overdue"
      query.where("due_date < ?", Date.today.beginning_of_day)
    when "p1"
      query.where(priority: 1)
    when "p2"
      query.where(priority: 2)
    when "p3"
      query.where(priority: 3)
    when "p4"
      query.where(priority: 4)
    when "inbox"
      query.where(project_id: nil)
    else
      if condition.start_with?('@')
        query.where(labels: { name: condition })
      elsif condition.start_with?('#')
        project_name = condition[1..-1]
        query.left_outer_joins(:project).where("projects.name ILIKE ?", "%#{project_name}%")
      else
        query.where("tasks.content ILIKE ?", "%#{condition}%")
      end
    end
  end
end
