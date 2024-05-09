module ApplicationHelper
    def employee_list(company_code)
        User.where(company_code: company_code)
    end
    def find_company_name(company_code)
        Client.find_by(company_code: company_code).company_name
    end
    def find_manager(company_code)
        User.find_by(company_code: company_code, role: 1)
    end
    def latest_wellbeings(company_code)
        array = WellbeingSurvey.joins(:user).where(users: { company_code: company_code })
        sorted_array = array.sort_by(&:created_at).reverse 
        filtered_array = sorted_array.uniq { |object| object.user_id }
    end
    def latest_journeys(company_code)
        array = JourneySurvey.joins(:user).where(users: { company_code: company_code })
        sorted_array = array.sort_by(&:created_at).reverse 
        filtered_array = sorted_array.uniq { |object| object.user_id }
    end
    def average_point_wb(array)
        column1_values = array.map(&:optimism)
        column2_values = array.map(&:useful)
        column3_values = array.map(&:relaxed)
        column4_values = array.map(&:problems)
        column5_values = array.map(&:thinking)
        column6_values = array.map(&:closeness)
        column7_values = array.map(&:decisiveness)

        average1 = column1_values.sum / column1_values.size.to_f 
        average2 = column2_values.sum / column2_values.size.to_f 
        average3 = column3_values.sum / column3_values.size.to_f  
        average4 = column4_values.sum / column4_values.size.to_f 
        average5 = column5_values.sum / column5_values.size.to_f 
        average6 = column6_values.sum / column6_values.size.to_f  
        average7 = column7_values.sum / column7_values.size.to_f 

        averages = ((average1 + average2 + average3 + average4 + average5 + average6 + average7)/7).round(1)
    end
    def average_point_jq(array)
        column1_values = array.map(&:confidence)
        column2_values = array.map(&:wellbeing)
        column3_values = array.map(&:relationship)
        column4_values = array.map(&:financial)
        column5_values = array.map(&:stress)
        column6_values = array.map(&:alcohol)
        column7_values = array.map(&:exercise)

        average1 = column1_values.sum / column1_values.size.to_f 
        average2 = column2_values.sum / column2_values.size.to_f 
        average3 = column3_values.sum / column3_values.size.to_f  
        average4 = column4_values.sum / column4_values.size.to_f 
        average5 = column5_values.sum / column5_values.size.to_f 
        average6 = column6_values.sum / column6_values.size.to_f  
        average7 = column7_values.sum / column7_values.size.to_f 

        averages = ((average1 + average2 + average3 + average4 + average5 + average6 + average7)/7).round(1)
    end
    def barchart_data(array1, array2)
        data = [["Wb", average_point_wb(array1)], ["Jq", average_point_jq(array2)]]
    end
end
