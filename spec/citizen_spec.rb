require_relative "../citizen"

describe Citizen do
  describe "#initialize" do
    it 'should return an instance of Citizen' do
      citizen = Citizen.new('Anna', 'Costello', 18)
      expect(citizen).to be_a(Citizen)
    end
  end

  describe "#can_vote?" do
    it 'should return true if the citizen is 18 or more' do
      citizen = Citizen.new('Anna', 'Costello', 18)
      expect(citizen.can_vote?).to eq(true)
    end

    it 'should return false if the citizen age is less than 18' do
      citizen = Citizen.new('Anna', 'Costello', 17)
      expect(citizen.can_vote?).to eq(false)
    end
  end

  describe '#full_name' do
    it 'should return a full name' do
      citizen = Citizen.new('anna', 'Costello', 17)
      expect(citizen.full_name).to eq('Anna Costello')
    end
  end
end
