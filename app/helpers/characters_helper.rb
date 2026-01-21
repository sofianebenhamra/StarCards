module CharactersHelper
  def pronoun_for(person)
    case person.gender.downcase
    when 'male'
      'He'
    when 'female'
      'She'
    else
      'They'
    end
  end
end
