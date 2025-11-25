module TasksHelper
  def priority_level_color(priority)
    case priority
    when 'high'
      'bg-red-100 text-red-800'
    when 'medium'
      'bg-yellow-100 text-yellow-800'
    when 'low'
      'bg-green-100 text-green-800'
    else
      'bg-gray-100 text-gray-800'
    end
  end

  def status_color(status)
    case status
    when 'completed'
      'bg-green-100 text-green-800'
    when 'in_progress'
      'bg-blue-100 text-blue-800'
    when 'todo'
      'bg-gray-100 text-gray-800'
    else
      'bg-gray-100 text-gray-800'
    end
  end
end