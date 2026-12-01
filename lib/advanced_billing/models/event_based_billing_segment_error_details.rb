# advanced_billing
#
# This file was automatically generated for Maxio by
# APIMATIC v3.0 ( https://www.apimatic.io ).

module AdvancedBilling
  # EventBasedBillingSegmentErrorDetails Model.
  class EventBasedBillingSegmentErrorDetails < BaseModel
    SKIP = Object.new
    private_constant :SKIP

    # The key of the object would be a number (an index in the request array)
    # where the error occurred. In the value object, the key represents the
    # field and the value is an array with error messages. In most cases, this
    # object would contain just one key.
    # @return [Hash[String, Object]]
    attr_accessor :segments

    # The key of the object would be a number (an index in the request array)
    # where the error occurred. In the value object, the key represents the
    # field and the value is an array with error messages. In most cases, this
    # object would contain just one key.
    # @return [Array[String]]
    attr_accessor :price_point

    # A mapping from model property names to API property names.
    def self.names
      @_hash = {} if @_hash.nil?
      @_hash['segments'] = 'segments'
      @_hash['price_point'] = 'price_point'
      @_hash
    end

    # An array for optional fields
    def self.optionals
      %w[
        segments
        price_point
      ]
    end

    # An array for nullable fields
    def self.nullables
      []
    end

    def initialize(segments: SKIP, price_point: SKIP, additional_properties: {})
      # Add additional model properties to the instance.
      additional_properties.each do |_name, _value|
        instance_variable_set("@#{_name}", _value)
      end

      @segments = segments unless segments == SKIP
      @price_point = price_point unless price_point == SKIP
    end

    # Creates an instance of the object from a hash.
    def self.from_hash(hash)
      return nil unless hash

      # Extract variables from the hash.
      segments = hash.key?('segments') ? hash['segments'] : SKIP
      price_point = hash.key?('price_point') ? hash['price_point'] : SKIP

      # Clean out expected properties from Hash.
      additional_properties = hash.reject { |k, _| names.value?(k) }

      # Create object from extracted values.
      EventBasedBillingSegmentErrorDetails.new(segments: segments,
                                               price_point: price_point,
                                               additional_properties: additional_properties)
    end

    # Provides a human-readable string representation of the object.
    def to_s
      class_name = self.class.name.split('::').last
      "<#{class_name} segments: #{@segments}, price_point: #{@price_point},"\
      " additional_properties: #{get_additional_properties}>"
    end

    # Provides a debugging-friendly string with detailed object information.
    def inspect
      class_name = self.class.name.split('::').last
      "<#{class_name} segments: #{@segments.inspect}, price_point: #{@price_point.inspect},"\
      " additional_properties: #{get_additional_properties}>"
    end
  end
end
