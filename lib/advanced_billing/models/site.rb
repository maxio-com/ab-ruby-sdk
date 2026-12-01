# advanced_billing
#
# This file was automatically generated for Maxio by
# APIMATIC v3.0 ( https://www.apimatic.io ).

module AdvancedBilling
  # Site Model.
  class Site < BaseModel
    SKIP = Object.new
    private_constant :SKIP

    # TODO: Write general description for this method
    # @return [Integer]
    attr_accessor :id

    # TODO: Write general description for this method
    # @return [String]
    attr_accessor :name

    # TODO: Write general description for this method
    # @return [String]
    attr_accessor :subdomain

    # TODO: Write general description for this method
    # @return [String]
    attr_accessor :currency

    # TODO: Write general description for this method
    # @return [Integer]
    attr_accessor :seller_id

    # TODO: Write general description for this method
    # @return [Array[String]]
    attr_accessor :non_primary_currencies

    # TODO: Write general description for this method
    # @return [TrueClass | FalseClass]
    attr_accessor :relationship_invoicing_enabled

    # TODO: Write general description for this method
    # @return [TrueClass | FalseClass]
    attr_accessor :schedule_subscription_cancellation_enabled

    # TODO: Write general description for this method
    # @return [TrueClass | FalseClass]
    attr_accessor :customer_hierarchy_enabled

    # TODO: Write general description for this method
    # @return [TrueClass | FalseClass]
    attr_accessor :whopays_enabled

    # TODO: Write general description for this method
    # @return [String]
    attr_accessor :whopays_default_payer

    # TODO: Write general description for this method
    # @return [AllocationSettings]
    attr_accessor :allocation_settings

    # TODO: Write general description for this method
    # @return [String]
    attr_accessor :default_payment_collection_method

    # TODO: Write general description for this method
    # @return [OrganizationAddress]
    attr_accessor :organization_address

    # TODO: Write general description for this method
    # @return [TaxConfiguration]
    attr_accessor :tax_configuration

    # TODO: Write general description for this method
    # @return [NetTerms]
    attr_accessor :net_terms

    # Whether the site has the multi-frequency billing feature enabled. Only
    # present when relationship invoicing is active.
    # @return [TrueClass | FalseClass]
    attr_accessor :multi_frequency_enabled

    # Whether the auto-renewals feature is enabled for this site.
    # @return [TrueClass | FalseClass]
    attr_accessor :auto_renewals_enabled

    # Indicates whether the site has list vs sales pricing enabled.
    # @return [TrueClass | FalseClass]
    attr_accessor :list_pricing_enabled

    # Indicates whether the site allows subscriptions without a plan.
    # @return [TrueClass | FalseClass]
    attr_accessor :planless_subscriptions_enabled

    # Whether the Billing Portal is enabled for this site.
    # @return [TrueClass | FalseClass]
    attr_accessor :portal_enabled

    # Whether the Billing Portal is enabled for this site.
    # @return [TrueClass | FalseClass]
    attr_accessor :test

    # Whether Entitlements is enabled for this site.
    # @return [TrueClass | FalseClass]
    attr_accessor :entitlements_enabled

    # Whether Wallets is enabled for this site.
    # @return [TrueClass | FalseClass]
    attr_accessor :wallets_enabled

    # Payment types accepted by this site, such as `credit_card` or
    # `bank_account`. The array is empty if no supported payment type is
    # available.
    # @return [Array[String]]
    attr_accessor :accepted_payment_types

    # A mapping from model property names to API property names.
    def self.names
      @_hash = {} if @_hash.nil?
      @_hash['id'] = 'id'
      @_hash['name'] = 'name'
      @_hash['subdomain'] = 'subdomain'
      @_hash['currency'] = 'currency'
      @_hash['seller_id'] = 'seller_id'
      @_hash['non_primary_currencies'] = 'non_primary_currencies'
      @_hash['relationship_invoicing_enabled'] =
        'relationship_invoicing_enabled'
      @_hash['schedule_subscription_cancellation_enabled'] =
        'schedule_subscription_cancellation_enabled'
      @_hash['customer_hierarchy_enabled'] = 'customer_hierarchy_enabled'
      @_hash['whopays_enabled'] = 'whopays_enabled'
      @_hash['whopays_default_payer'] = 'whopays_default_payer'
      @_hash['allocation_settings'] = 'allocation_settings'
      @_hash['default_payment_collection_method'] =
        'default_payment_collection_method'
      @_hash['organization_address'] = 'organization_address'
      @_hash['tax_configuration'] = 'tax_configuration'
      @_hash['net_terms'] = 'net_terms'
      @_hash['multi_frequency_enabled'] = 'multi_frequency_enabled'
      @_hash['auto_renewals_enabled'] = 'auto_renewals_enabled'
      @_hash['list_pricing_enabled'] = 'list_pricing_enabled'
      @_hash['planless_subscriptions_enabled'] =
        'planless_subscriptions_enabled'
      @_hash['portal_enabled'] = 'portal_enabled'
      @_hash['test'] = 'test'
      @_hash['entitlements_enabled'] = 'entitlements_enabled'
      @_hash['wallets_enabled'] = 'wallets_enabled'
      @_hash['accepted_payment_types'] = 'accepted_payment_types'
      @_hash
    end

    # An array for optional fields
    def self.optionals
      %w[
        id
        name
        subdomain
        currency
        seller_id
        non_primary_currencies
        relationship_invoicing_enabled
        schedule_subscription_cancellation_enabled
        customer_hierarchy_enabled
        whopays_enabled
        whopays_default_payer
        allocation_settings
        default_payment_collection_method
        organization_address
        tax_configuration
        net_terms
        multi_frequency_enabled
        auto_renewals_enabled
        list_pricing_enabled
        planless_subscriptions_enabled
        portal_enabled
        test
        entitlements_enabled
        wallets_enabled
        accepted_payment_types
      ]
    end

    # An array for nullable fields
    def self.nullables
      []
    end

    def initialize(id: SKIP, name: SKIP, subdomain: SKIP, currency: SKIP,
                   seller_id: SKIP, non_primary_currencies: SKIP,
                   relationship_invoicing_enabled: SKIP,
                   schedule_subscription_cancellation_enabled: SKIP,
                   customer_hierarchy_enabled: SKIP, whopays_enabled: SKIP,
                   whopays_default_payer: SKIP, allocation_settings: SKIP,
                   default_payment_collection_method: SKIP,
                   organization_address: SKIP, tax_configuration: SKIP,
                   net_terms: SKIP, multi_frequency_enabled: SKIP,
                   auto_renewals_enabled: SKIP, list_pricing_enabled: SKIP,
                   planless_subscriptions_enabled: SKIP, portal_enabled: SKIP,
                   test: SKIP, entitlements_enabled: SKIP,
                   wallets_enabled: SKIP, accepted_payment_types: SKIP,
                   additional_properties: {})
      # Add additional model properties to the instance.
      additional_properties.each do |_name, _value|
        instance_variable_set("@#{_name}", _value)
      end

      @id = id unless id == SKIP
      @name = name unless name == SKIP
      @subdomain = subdomain unless subdomain == SKIP
      @currency = currency unless currency == SKIP
      @seller_id = seller_id unless seller_id == SKIP
      @non_primary_currencies = non_primary_currencies unless non_primary_currencies == SKIP
      unless relationship_invoicing_enabled == SKIP
        @relationship_invoicing_enabled =
          relationship_invoicing_enabled
      end
      unless schedule_subscription_cancellation_enabled == SKIP
        @schedule_subscription_cancellation_enabled =
          schedule_subscription_cancellation_enabled
      end
      unless customer_hierarchy_enabled == SKIP
        @customer_hierarchy_enabled =
          customer_hierarchy_enabled
      end
      @whopays_enabled = whopays_enabled unless whopays_enabled == SKIP
      @whopays_default_payer = whopays_default_payer unless whopays_default_payer == SKIP
      @allocation_settings = allocation_settings unless allocation_settings == SKIP
      unless default_payment_collection_method == SKIP
        @default_payment_collection_method =
          default_payment_collection_method
      end
      @organization_address = organization_address unless organization_address == SKIP
      @tax_configuration = tax_configuration unless tax_configuration == SKIP
      @net_terms = net_terms unless net_terms == SKIP
      @multi_frequency_enabled = multi_frequency_enabled unless multi_frequency_enabled == SKIP
      @auto_renewals_enabled = auto_renewals_enabled unless auto_renewals_enabled == SKIP
      @list_pricing_enabled = list_pricing_enabled unless list_pricing_enabled == SKIP
      unless planless_subscriptions_enabled == SKIP
        @planless_subscriptions_enabled =
          planless_subscriptions_enabled
      end
      @portal_enabled = portal_enabled unless portal_enabled == SKIP
      @test = test unless test == SKIP
      @entitlements_enabled = entitlements_enabled unless entitlements_enabled == SKIP
      @wallets_enabled = wallets_enabled unless wallets_enabled == SKIP
      @accepted_payment_types = accepted_payment_types unless accepted_payment_types == SKIP
    end

    # Creates an instance of the object from a hash.
    def self.from_hash(hash)
      return nil unless hash

      # Extract variables from the hash.
      id = hash.key?('id') ? hash['id'] : SKIP
      name = hash.key?('name') ? hash['name'] : SKIP
      subdomain = hash.key?('subdomain') ? hash['subdomain'] : SKIP
      currency = hash.key?('currency') ? hash['currency'] : SKIP
      seller_id = hash.key?('seller_id') ? hash['seller_id'] : SKIP
      non_primary_currencies =
        hash.key?('non_primary_currencies') ? hash['non_primary_currencies'] : SKIP
      relationship_invoicing_enabled =
        hash.key?('relationship_invoicing_enabled') ? hash['relationship_invoicing_enabled'] : SKIP
      schedule_subscription_cancellation_enabled =
        hash.key?('schedule_subscription_cancellation_enabled') ? hash['schedule_subscription_cancellation_enabled'] : SKIP
      customer_hierarchy_enabled =
        hash.key?('customer_hierarchy_enabled') ? hash['customer_hierarchy_enabled'] : SKIP
      whopays_enabled =
        hash.key?('whopays_enabled') ? hash['whopays_enabled'] : SKIP
      whopays_default_payer =
        hash.key?('whopays_default_payer') ? hash['whopays_default_payer'] : SKIP
      allocation_settings = AllocationSettings.from_hash(hash['allocation_settings']) if
        hash['allocation_settings']
      default_payment_collection_method =
        hash.key?('default_payment_collection_method') ? hash['default_payment_collection_method'] : SKIP
      organization_address = OrganizationAddress.from_hash(hash['organization_address']) if
        hash['organization_address']
      tax_configuration = TaxConfiguration.from_hash(hash['tax_configuration']) if
        hash['tax_configuration']
      net_terms = NetTerms.from_hash(hash['net_terms']) if hash['net_terms']
      multi_frequency_enabled =
        hash.key?('multi_frequency_enabled') ? hash['multi_frequency_enabled'] : SKIP
      auto_renewals_enabled =
        hash.key?('auto_renewals_enabled') ? hash['auto_renewals_enabled'] : SKIP
      list_pricing_enabled =
        hash.key?('list_pricing_enabled') ? hash['list_pricing_enabled'] : SKIP
      planless_subscriptions_enabled =
        hash.key?('planless_subscriptions_enabled') ? hash['planless_subscriptions_enabled'] : SKIP
      portal_enabled =
        hash.key?('portal_enabled') ? hash['portal_enabled'] : SKIP
      test = hash.key?('test') ? hash['test'] : SKIP
      entitlements_enabled =
        hash.key?('entitlements_enabled') ? hash['entitlements_enabled'] : SKIP
      wallets_enabled =
        hash.key?('wallets_enabled') ? hash['wallets_enabled'] : SKIP
      accepted_payment_types =
        hash.key?('accepted_payment_types') ? hash['accepted_payment_types'] : SKIP

      # Clean out expected properties from Hash.
      additional_properties = hash.reject { |k, _| names.value?(k) }

      # Create object from extracted values.
      Site.new(id: id,
               name: name,
               subdomain: subdomain,
               currency: currency,
               seller_id: seller_id,
               non_primary_currencies: non_primary_currencies,
               relationship_invoicing_enabled: relationship_invoicing_enabled,
               schedule_subscription_cancellation_enabled: schedule_subscription_cancellation_enabled,
               customer_hierarchy_enabled: customer_hierarchy_enabled,
               whopays_enabled: whopays_enabled,
               whopays_default_payer: whopays_default_payer,
               allocation_settings: allocation_settings,
               default_payment_collection_method: default_payment_collection_method,
               organization_address: organization_address,
               tax_configuration: tax_configuration,
               net_terms: net_terms,
               multi_frequency_enabled: multi_frequency_enabled,
               auto_renewals_enabled: auto_renewals_enabled,
               list_pricing_enabled: list_pricing_enabled,
               planless_subscriptions_enabled: planless_subscriptions_enabled,
               portal_enabled: portal_enabled,
               test: test,
               entitlements_enabled: entitlements_enabled,
               wallets_enabled: wallets_enabled,
               accepted_payment_types: accepted_payment_types,
               additional_properties: additional_properties)
    end

    # Provides a human-readable string representation of the object.
    def to_s
      class_name = self.class.name.split('::').last
      "<#{class_name} id: #{@id}, name: #{@name}, subdomain: #{@subdomain}, currency:"\
      " #{@currency}, seller_id: #{@seller_id}, non_primary_currencies:"\
      " #{@non_primary_currencies}, relationship_invoicing_enabled:"\
      " #{@relationship_invoicing_enabled}, schedule_subscription_cancellation_enabled:"\
      " #{@schedule_subscription_cancellation_enabled}, customer_hierarchy_enabled:"\
      " #{@customer_hierarchy_enabled}, whopays_enabled: #{@whopays_enabled},"\
      " whopays_default_payer: #{@whopays_default_payer}, allocation_settings:"\
      " #{@allocation_settings}, default_payment_collection_method:"\
      " #{@default_payment_collection_method}, organization_address: #{@organization_address},"\
      " tax_configuration: #{@tax_configuration}, net_terms: #{@net_terms},"\
      " multi_frequency_enabled: #{@multi_frequency_enabled}, auto_renewals_enabled:"\
      " #{@auto_renewals_enabled}, list_pricing_enabled: #{@list_pricing_enabled},"\
      " planless_subscriptions_enabled: #{@planless_subscriptions_enabled}, portal_enabled:"\
      " #{@portal_enabled}, test: #{@test}, entitlements_enabled: #{@entitlements_enabled},"\
      " wallets_enabled: #{@wallets_enabled}, accepted_payment_types: #{@accepted_payment_types},"\
      " additional_properties: #{get_additional_properties}>"
    end

    # Provides a debugging-friendly string with detailed object information.
    def inspect
      class_name = self.class.name.split('::').last
      "<#{class_name} id: #{@id.inspect}, name: #{@name.inspect}, subdomain:"\
      " #{@subdomain.inspect}, currency: #{@currency.inspect}, seller_id: #{@seller_id.inspect},"\
      " non_primary_currencies: #{@non_primary_currencies.inspect},"\
      " relationship_invoicing_enabled: #{@relationship_invoicing_enabled.inspect},"\
      ' schedule_subscription_cancellation_enabled:'\
      " #{@schedule_subscription_cancellation_enabled.inspect}, customer_hierarchy_enabled:"\
      " #{@customer_hierarchy_enabled.inspect}, whopays_enabled: #{@whopays_enabled.inspect},"\
      " whopays_default_payer: #{@whopays_default_payer.inspect}, allocation_settings:"\
      " #{@allocation_settings.inspect}, default_payment_collection_method:"\
      " #{@default_payment_collection_method.inspect}, organization_address:"\
      " #{@organization_address.inspect}, tax_configuration: #{@tax_configuration.inspect},"\
      " net_terms: #{@net_terms.inspect}, multi_frequency_enabled:"\
      " #{@multi_frequency_enabled.inspect}, auto_renewals_enabled:"\
      " #{@auto_renewals_enabled.inspect}, list_pricing_enabled: #{@list_pricing_enabled.inspect},"\
      " planless_subscriptions_enabled: #{@planless_subscriptions_enabled.inspect},"\
      " portal_enabled: #{@portal_enabled.inspect}, test: #{@test.inspect}, entitlements_enabled:"\
      " #{@entitlements_enabled.inspect}, wallets_enabled: #{@wallets_enabled.inspect},"\
      " accepted_payment_types: #{@accepted_payment_types.inspect}, additional_properties:"\
      " #{get_additional_properties}>"
    end
  end
end
