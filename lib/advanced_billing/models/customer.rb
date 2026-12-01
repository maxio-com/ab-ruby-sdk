# advanced_billing
#
# This file was automatically generated for Maxio by
# APIMATIC v3.0 ( https://www.apimatic.io ).

require 'date'
module AdvancedBilling
  # Customer Model.
  class Customer < BaseModel
    SKIP = Object.new
    private_constant :SKIP

    # The first name of the customer
    # @return [String]
    attr_accessor :first_name

    # The last name of the customer
    # @return [String]
    attr_accessor :last_name

    # The email address of the customer
    # @return [String]
    attr_accessor :email

    # “A comma-separated list of emails that should be cc’d on all customer
    # communications (e.g., “joe@example.com, sue@example.com”)”
    # @return [String]
    attr_accessor :cc_emails

    # The organization of the customer. If no value, `null` or empty string is
    # provided, `organization` will be populated with the customer's first and
    # last name, separated with a space.
    # @return [String]
    attr_accessor :organization

    # The unique identifier used within your own application for this customer
    # @return [String]
    attr_accessor :reference

    # The customer ID in Chargify
    # @return [Integer]
    attr_accessor :id

    # The timestamp in which the customer object was created in Chargify
    # @return [DateTime]
    attr_accessor :created_at

    # The timestamp in which the customer object was last edited
    # @return [DateTime]
    attr_accessor :updated_at

    # The customer’s shipping street address (e.g., “123 Main St.”)
    # @return [String]
    attr_accessor :address

    # Second line of the customer’s shipping address e.g., “Apt. 100”
    # @return [String]
    attr_accessor :address_2

    # The customer’s shipping address city (e.g., “Boston”)
    # @return [String]
    attr_accessor :city

    # The customer’s shipping address state (e.g., “MA”)
    # @return [String]
    attr_accessor :state

    # The customer's full name of state
    # @return [String]
    attr_accessor :state_name

    # The customer’s shipping address zip code (e.g., “12345”)
    # @return [String]
    attr_accessor :zip

    # The customer shipping address country
    # @return [String]
    attr_accessor :country

    # The customer's full name of country
    # @return [String]
    attr_accessor :country_name

    # The phone number of the customer
    # @return [String]
    attr_accessor :phone

    # Is the customer verified to use ACH as a payment method.
    # @return [TrueClass | FalseClass]
    attr_accessor :verified

    # The timestamp of when the Billing Portal entry was created at for the
    # customer
    # @return [DateTime]
    attr_accessor :portal_customer_created_at

    # The timestamp of when the Billing Portal invite was last sent at
    # @return [DateTime]
    attr_accessor :portal_invite_last_sent_at

    # The timestamp of when the Billing Portal invite was last accepted
    # @return [DateTime]
    attr_accessor :portal_invite_last_accepted_at

    # The tax exempt status for the customer. Acceptable values are true or 1
    # for true and false or 0 for false.
    # @return [TrueClass | FalseClass]
    attr_accessor :tax_exempt

    # Whether surcharging is enabled for the customer. Only included on sites
    # where surcharging control is enabled.
    # @return [TrueClass | FalseClass]
    attr_accessor :surcharging

    # The VAT business identification number for the customer. This number is
    # used to determine VAT tax opt out rules. It is not validated when added or
    # updated on a customer record. Instead, it is validated via VIES before
    # calculating taxes. Only valid business identification numbers will allow
    # for VAT opt out. When the customer holds an entity identifier, this field
    # returns that identifier's value, whatever its kind.
    # @return [String]
    attr_accessor :vat_number

    # The two-letter ISO 3166-1 country code that qualifies the customer's VAT
    # number. Set to `null` when an identifier is stored through
    # `entity_identifier_kind` for a kind that is not tied to a VAT country,
    # meaning `company_reg`, `gln`, `duns`, or `lei`.
    # @return [String]
    attr_accessor :vat_country

    # The kind of tax or business identifier held by the customer. Returned as
    # `null` when the customer has no entity identifier, including a legacy
    # customer whose `vat_number` predates entity identifiers.
    # @return [EntityIdentifierKind]
    attr_accessor :entity_identifier_kind

    # The value of the customer's tax or business identifier. Returned as `null`
    # when the customer has no entity identifier.
    # @return [String]
    attr_accessor :entity_identifier_value

    # The parent ID in Chargify if applicable. Parent is another Customer
    # object.
    # @return [Integer]
    attr_accessor :parent_id

    # The locale for the customer to identify language-region
    # @return [String]
    attr_accessor :locale

    # The locale for the customer to identify language-region
    # @return [String]
    attr_accessor :default_subscription_group_uid

    # The Salesforce ID for the customer
    # @return [String]
    attr_accessor :salesforce_id

    # The Tax Exemption Reason Code for the customer
    # @return [String]
    attr_accessor :tax_exempt_reason

    # The default auto-renewal profile ID for the customer
    # @return [Integer]
    attr_accessor :default_auto_renewal_profile_id

    # The Maxio-generated unique identifier for the customer.
    # @return [String]
    attr_accessor :maxioid

    # The ID of the Branding Theme assigned to this customer as the customer's
    # default Branding Theme. This customer-level Branding Theme is used when a
    # subscription does not have its own subscription-level Branding Theme.
    # Available only when Branding Themes are enabled for the site.
    # @return [Integer]
    attr_accessor :branding_theme_id

    # The kind of electronic address held by the customer, such as `ovt_fi` or
    # `addressing_line_fr`. Returned as `null` when the customer has no
    # electronic address.
    # @return [String]
    attr_accessor :electronic_address_kind

    # The customer's electronic address identifier value. Returned as `null`
    # when the customer has no electronic address.
    # @return [String]
    attr_accessor :electronic_address_value

    # The customer's autopay enrollment mode: `disabled`, `manual_enroll`, or
    # `auto_enroll`. Returned as `null` when no mode is set. This field is
    # omitted on sites without invoice-centric billing.
    # @return [String]
    attr_accessor :autopay_enrollment

    # A mapping from model property names to API property names.
    def self.names
      @_hash = {} if @_hash.nil?
      @_hash['first_name'] = 'first_name'
      @_hash['last_name'] = 'last_name'
      @_hash['email'] = 'email'
      @_hash['cc_emails'] = 'cc_emails'
      @_hash['organization'] = 'organization'
      @_hash['reference'] = 'reference'
      @_hash['id'] = 'id'
      @_hash['created_at'] = 'created_at'
      @_hash['updated_at'] = 'updated_at'
      @_hash['address'] = 'address'
      @_hash['address_2'] = 'address_2'
      @_hash['city'] = 'city'
      @_hash['state'] = 'state'
      @_hash['state_name'] = 'state_name'
      @_hash['zip'] = 'zip'
      @_hash['country'] = 'country'
      @_hash['country_name'] = 'country_name'
      @_hash['phone'] = 'phone'
      @_hash['verified'] = 'verified'
      @_hash['portal_customer_created_at'] = 'portal_customer_created_at'
      @_hash['portal_invite_last_sent_at'] = 'portal_invite_last_sent_at'
      @_hash['portal_invite_last_accepted_at'] =
        'portal_invite_last_accepted_at'
      @_hash['tax_exempt'] = 'tax_exempt'
      @_hash['surcharging'] = 'surcharging'
      @_hash['vat_number'] = 'vat_number'
      @_hash['vat_country'] = 'vat_country'
      @_hash['entity_identifier_kind'] = 'entity_identifier_kind'
      @_hash['entity_identifier_value'] = 'entity_identifier_value'
      @_hash['parent_id'] = 'parent_id'
      @_hash['locale'] = 'locale'
      @_hash['default_subscription_group_uid'] =
        'default_subscription_group_uid'
      @_hash['salesforce_id'] = 'salesforce_id'
      @_hash['tax_exempt_reason'] = 'tax_exempt_reason'
      @_hash['default_auto_renewal_profile_id'] =
        'default_auto_renewal_profile_id'
      @_hash['maxioid'] = 'maxioid'
      @_hash['branding_theme_id'] = 'branding_theme_id'
      @_hash['electronic_address_kind'] = 'electronic_address_kind'
      @_hash['electronic_address_value'] = 'electronic_address_value'
      @_hash['autopay_enrollment'] = 'autopay_enrollment'
      @_hash
    end

    # An array for optional fields
    def self.optionals
      %w[
        first_name
        last_name
        email
        cc_emails
        organization
        reference
        id
        created_at
        updated_at
        address
        address_2
        city
        state
        state_name
        zip
        country
        country_name
        phone
        verified
        portal_customer_created_at
        portal_invite_last_sent_at
        portal_invite_last_accepted_at
        tax_exempt
        surcharging
        vat_number
        vat_country
        entity_identifier_kind
        entity_identifier_value
        parent_id
        locale
        default_subscription_group_uid
        salesforce_id
        tax_exempt_reason
        default_auto_renewal_profile_id
        maxioid
        branding_theme_id
        electronic_address_kind
        electronic_address_value
        autopay_enrollment
      ]
    end

    # An array for nullable fields
    def self.nullables
      %w[
        cc_emails
        organization
        reference
        address
        address_2
        city
        state
        state_name
        zip
        country
        country_name
        phone
        verified
        portal_customer_created_at
        portal_invite_last_sent_at
        portal_invite_last_accepted_at
        vat_number
        vat_country
        entity_identifier_kind
        entity_identifier_value
        parent_id
        locale
        default_subscription_group_uid
        salesforce_id
        tax_exempt_reason
        default_auto_renewal_profile_id
        maxioid
        branding_theme_id
        electronic_address_kind
        electronic_address_value
        autopay_enrollment
      ]
    end

    def initialize(first_name: SKIP, last_name: SKIP, email: SKIP,
                   cc_emails: SKIP, organization: SKIP, reference: SKIP,
                   id: SKIP, created_at: SKIP, updated_at: SKIP, address: SKIP,
                   address_2: SKIP, city: SKIP, state: SKIP, state_name: SKIP,
                   zip: SKIP, country: SKIP, country_name: SKIP, phone: SKIP,
                   verified: SKIP, portal_customer_created_at: SKIP,
                   portal_invite_last_sent_at: SKIP,
                   portal_invite_last_accepted_at: SKIP, tax_exempt: SKIP,
                   surcharging: SKIP, vat_number: SKIP, vat_country: SKIP,
                   entity_identifier_kind: SKIP, entity_identifier_value: SKIP,
                   parent_id: SKIP, locale: SKIP,
                   default_subscription_group_uid: SKIP, salesforce_id: SKIP,
                   tax_exempt_reason: SKIP,
                   default_auto_renewal_profile_id: SKIP, maxioid: SKIP,
                   branding_theme_id: SKIP, electronic_address_kind: SKIP,
                   electronic_address_value: SKIP, autopay_enrollment: SKIP,
                   additional_properties: {})
      # Add additional model properties to the instance.
      additional_properties.each do |_name, _value|
        instance_variable_set("@#{_name}", _value)
      end

      @first_name = first_name unless first_name == SKIP
      @last_name = last_name unless last_name == SKIP
      @email = email unless email == SKIP
      @cc_emails = cc_emails unless cc_emails == SKIP
      @organization = organization unless organization == SKIP
      @reference = reference unless reference == SKIP
      @id = id unless id == SKIP
      @created_at = created_at unless created_at == SKIP
      @updated_at = updated_at unless updated_at == SKIP
      @address = address unless address == SKIP
      @address_2 = address_2 unless address_2 == SKIP
      @city = city unless city == SKIP
      @state = state unless state == SKIP
      @state_name = state_name unless state_name == SKIP
      @zip = zip unless zip == SKIP
      @country = country unless country == SKIP
      @country_name = country_name unless country_name == SKIP
      @phone = phone unless phone == SKIP
      @verified = verified unless verified == SKIP
      unless portal_customer_created_at == SKIP
        @portal_customer_created_at =
          portal_customer_created_at
      end
      unless portal_invite_last_sent_at == SKIP
        @portal_invite_last_sent_at =
          portal_invite_last_sent_at
      end
      unless portal_invite_last_accepted_at == SKIP
        @portal_invite_last_accepted_at =
          portal_invite_last_accepted_at
      end
      @tax_exempt = tax_exempt unless tax_exempt == SKIP
      @surcharging = surcharging unless surcharging == SKIP
      @vat_number = vat_number unless vat_number == SKIP
      @vat_country = vat_country unless vat_country == SKIP
      @entity_identifier_kind = entity_identifier_kind unless entity_identifier_kind == SKIP
      @entity_identifier_value = entity_identifier_value unless entity_identifier_value == SKIP
      @parent_id = parent_id unless parent_id == SKIP
      @locale = locale unless locale == SKIP
      unless default_subscription_group_uid == SKIP
        @default_subscription_group_uid =
          default_subscription_group_uid
      end
      @salesforce_id = salesforce_id unless salesforce_id == SKIP
      @tax_exempt_reason = tax_exempt_reason unless tax_exempt_reason == SKIP
      unless default_auto_renewal_profile_id == SKIP
        @default_auto_renewal_profile_id =
          default_auto_renewal_profile_id
      end
      @maxioid = maxioid unless maxioid == SKIP
      @branding_theme_id = branding_theme_id unless branding_theme_id == SKIP
      @electronic_address_kind = electronic_address_kind unless electronic_address_kind == SKIP
      @electronic_address_value = electronic_address_value unless electronic_address_value == SKIP
      @autopay_enrollment = autopay_enrollment unless autopay_enrollment == SKIP
    end

    # Creates an instance of the object from a hash.
    def self.from_hash(hash)
      return nil unless hash

      # Extract variables from the hash.
      first_name = hash.key?('first_name') ? hash['first_name'] : SKIP
      last_name = hash.key?('last_name') ? hash['last_name'] : SKIP
      email = hash.key?('email') ? hash['email'] : SKIP
      cc_emails = hash.key?('cc_emails') ? hash['cc_emails'] : SKIP
      organization = hash.key?('organization') ? hash['organization'] : SKIP
      reference = hash.key?('reference') ? hash['reference'] : SKIP
      id = hash.key?('id') ? hash['id'] : SKIP
      created_at = if hash.key?('created_at')
                     (DateTimeHelper.from_rfc3339(hash['created_at']) if hash['created_at'])
                   else
                     SKIP
                   end
      updated_at = if hash.key?('updated_at')
                     (DateTimeHelper.from_rfc3339(hash['updated_at']) if hash['updated_at'])
                   else
                     SKIP
                   end
      address = hash.key?('address') ? hash['address'] : SKIP
      address_2 = hash.key?('address_2') ? hash['address_2'] : SKIP
      city = hash.key?('city') ? hash['city'] : SKIP
      state = hash.key?('state') ? hash['state'] : SKIP
      state_name = hash.key?('state_name') ? hash['state_name'] : SKIP
      zip = hash.key?('zip') ? hash['zip'] : SKIP
      country = hash.key?('country') ? hash['country'] : SKIP
      country_name = hash.key?('country_name') ? hash['country_name'] : SKIP
      phone = hash.key?('phone') ? hash['phone'] : SKIP
      verified = hash.key?('verified') ? hash['verified'] : SKIP
      portal_customer_created_at = if hash.key?('portal_customer_created_at')
                                     (DateTimeHelper.from_rfc3339(hash['portal_customer_created_at']) if hash['portal_customer_created_at'])
                                   else
                                     SKIP
                                   end
      portal_invite_last_sent_at = if hash.key?('portal_invite_last_sent_at')
                                     (DateTimeHelper.from_rfc3339(hash['portal_invite_last_sent_at']) if hash['portal_invite_last_sent_at'])
                                   else
                                     SKIP
                                   end
      portal_invite_last_accepted_at = if hash.key?('portal_invite_last_accepted_at')
                                         (DateTimeHelper.from_rfc3339(hash['portal_invite_last_accepted_at']) if hash['portal_invite_last_accepted_at'])
                                       else
                                         SKIP
                                       end
      tax_exempt = hash.key?('tax_exempt') ? hash['tax_exempt'] : SKIP
      surcharging = hash.key?('surcharging') ? hash['surcharging'] : SKIP
      vat_number = hash.key?('vat_number') ? hash['vat_number'] : SKIP
      vat_country = hash.key?('vat_country') ? hash['vat_country'] : SKIP
      entity_identifier_kind =
        hash.key?('entity_identifier_kind') ? hash['entity_identifier_kind'] : SKIP
      entity_identifier_value =
        hash.key?('entity_identifier_value') ? hash['entity_identifier_value'] : SKIP
      parent_id = hash.key?('parent_id') ? hash['parent_id'] : SKIP
      locale = hash.key?('locale') ? hash['locale'] : SKIP
      default_subscription_group_uid =
        hash.key?('default_subscription_group_uid') ? hash['default_subscription_group_uid'] : SKIP
      salesforce_id = hash.key?('salesforce_id') ? hash['salesforce_id'] : SKIP
      tax_exempt_reason =
        hash.key?('tax_exempt_reason') ? hash['tax_exempt_reason'] : SKIP
      default_auto_renewal_profile_id =
        hash.key?('default_auto_renewal_profile_id') ? hash['default_auto_renewal_profile_id'] : SKIP
      maxioid = hash.key?('maxioid') ? hash['maxioid'] : SKIP
      branding_theme_id =
        hash.key?('branding_theme_id') ? hash['branding_theme_id'] : SKIP
      electronic_address_kind =
        hash.key?('electronic_address_kind') ? hash['electronic_address_kind'] : SKIP
      electronic_address_value =
        hash.key?('electronic_address_value') ? hash['electronic_address_value'] : SKIP
      autopay_enrollment =
        hash.key?('autopay_enrollment') ? hash['autopay_enrollment'] : SKIP

      # Clean out expected properties from Hash.
      additional_properties = hash.reject { |k, _| names.value?(k) }

      # Create object from extracted values.
      Customer.new(first_name: first_name,
                   last_name: last_name,
                   email: email,
                   cc_emails: cc_emails,
                   organization: organization,
                   reference: reference,
                   id: id,
                   created_at: created_at,
                   updated_at: updated_at,
                   address: address,
                   address_2: address_2,
                   city: city,
                   state: state,
                   state_name: state_name,
                   zip: zip,
                   country: country,
                   country_name: country_name,
                   phone: phone,
                   verified: verified,
                   portal_customer_created_at: portal_customer_created_at,
                   portal_invite_last_sent_at: portal_invite_last_sent_at,
                   portal_invite_last_accepted_at: portal_invite_last_accepted_at,
                   tax_exempt: tax_exempt,
                   surcharging: surcharging,
                   vat_number: vat_number,
                   vat_country: vat_country,
                   entity_identifier_kind: entity_identifier_kind,
                   entity_identifier_value: entity_identifier_value,
                   parent_id: parent_id,
                   locale: locale,
                   default_subscription_group_uid: default_subscription_group_uid,
                   salesforce_id: salesforce_id,
                   tax_exempt_reason: tax_exempt_reason,
                   default_auto_renewal_profile_id: default_auto_renewal_profile_id,
                   maxioid: maxioid,
                   branding_theme_id: branding_theme_id,
                   electronic_address_kind: electronic_address_kind,
                   electronic_address_value: electronic_address_value,
                   autopay_enrollment: autopay_enrollment,
                   additional_properties: additional_properties)
    end

    def to_custom_created_at
      DateTimeHelper.to_rfc3339(created_at)
    end

    def to_custom_updated_at
      DateTimeHelper.to_rfc3339(updated_at)
    end

    def to_custom_portal_customer_created_at
      DateTimeHelper.to_rfc3339(portal_customer_created_at)
    end

    def to_custom_portal_invite_last_sent_at
      DateTimeHelper.to_rfc3339(portal_invite_last_sent_at)
    end

    def to_custom_portal_invite_last_accepted_at
      DateTimeHelper.to_rfc3339(portal_invite_last_accepted_at)
    end

    # Validates an instance of the object from a given value.
    # @param [Customer | Hash] The value against the validation is performed.
    def self.validate(value)
      return true if value.instance_of? self

      return false unless value.instance_of? Hash

      true
    end

    # Provides a human-readable string representation of the object.
    def to_s
      class_name = self.class.name.split('::').last
      "<#{class_name} first_name: #{@first_name}, last_name: #{@last_name}, email: #{@email},"\
      " cc_emails: #{@cc_emails}, organization: #{@organization}, reference: #{@reference}, id:"\
      " #{@id}, created_at: #{@created_at}, updated_at: #{@updated_at}, address: #{@address},"\
      " address_2: #{@address_2}, city: #{@city}, state: #{@state}, state_name: #{@state_name},"\
      " zip: #{@zip}, country: #{@country}, country_name: #{@country_name}, phone: #{@phone},"\
      " verified: #{@verified}, portal_customer_created_at: #{@portal_customer_created_at},"\
      " portal_invite_last_sent_at: #{@portal_invite_last_sent_at},"\
      " portal_invite_last_accepted_at: #{@portal_invite_last_accepted_at}, tax_exempt:"\
      " #{@tax_exempt}, surcharging: #{@surcharging}, vat_number: #{@vat_number}, vat_country:"\
      " #{@vat_country}, entity_identifier_kind: #{@entity_identifier_kind},"\
      " entity_identifier_value: #{@entity_identifier_value}, parent_id: #{@parent_id}, locale:"\
      " #{@locale}, default_subscription_group_uid: #{@default_subscription_group_uid},"\
      " salesforce_id: #{@salesforce_id}, tax_exempt_reason: #{@tax_exempt_reason},"\
      " default_auto_renewal_profile_id: #{@default_auto_renewal_profile_id}, maxioid:"\
      " #{@maxioid}, branding_theme_id: #{@branding_theme_id}, electronic_address_kind:"\
      " #{@electronic_address_kind}, electronic_address_value: #{@electronic_address_value},"\
      " autopay_enrollment: #{@autopay_enrollment}, additional_properties:"\
      " #{get_additional_properties}>"
    end

    # Provides a debugging-friendly string with detailed object information.
    def inspect
      class_name = self.class.name.split('::').last
      "<#{class_name} first_name: #{@first_name.inspect}, last_name: #{@last_name.inspect},"\
      " email: #{@email.inspect}, cc_emails: #{@cc_emails.inspect}, organization:"\
      " #{@organization.inspect}, reference: #{@reference.inspect}, id: #{@id.inspect},"\
      " created_at: #{@created_at.inspect}, updated_at: #{@updated_at.inspect}, address:"\
      " #{@address.inspect}, address_2: #{@address_2.inspect}, city: #{@city.inspect}, state:"\
      " #{@state.inspect}, state_name: #{@state_name.inspect}, zip: #{@zip.inspect}, country:"\
      " #{@country.inspect}, country_name: #{@country_name.inspect}, phone: #{@phone.inspect},"\
      " verified: #{@verified.inspect}, portal_customer_created_at:"\
      " #{@portal_customer_created_at.inspect}, portal_invite_last_sent_at:"\
      " #{@portal_invite_last_sent_at.inspect}, portal_invite_last_accepted_at:"\
      " #{@portal_invite_last_accepted_at.inspect}, tax_exempt: #{@tax_exempt.inspect},"\
      " surcharging: #{@surcharging.inspect}, vat_number: #{@vat_number.inspect}, vat_country:"\
      " #{@vat_country.inspect}, entity_identifier_kind: #{@entity_identifier_kind.inspect},"\
      " entity_identifier_value: #{@entity_identifier_value.inspect}, parent_id:"\
      " #{@parent_id.inspect}, locale: #{@locale.inspect}, default_subscription_group_uid:"\
      " #{@default_subscription_group_uid.inspect}, salesforce_id: #{@salesforce_id.inspect},"\
      " tax_exempt_reason: #{@tax_exempt_reason.inspect}, default_auto_renewal_profile_id:"\
      " #{@default_auto_renewal_profile_id.inspect}, maxioid: #{@maxioid.inspect},"\
      " branding_theme_id: #{@branding_theme_id.inspect}, electronic_address_kind:"\
      " #{@electronic_address_kind.inspect}, electronic_address_value:"\
      " #{@electronic_address_value.inspect}, autopay_enrollment: #{@autopay_enrollment.inspect},"\
      " additional_properties: #{get_additional_properties}>"
    end
  end
end
