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
end
