@generate
Feature: Generate identifiers

  Scenario Outline: Generate identifiers for existing applications
    When I request to generate identifiers with <transport>:
      | application | <application> |
      | count       | <count>       |
    Then I should receive generated identifiers from <transport>:
      | application | <application> |
      | count       | <count>       |

    @http
    Examples: HTTP
      | transport | application | count |
      | HTTP      | uuid        | 1     |
      | HTTP      | uuid        | 2     |
      | HTTP      | uuid_alias  | 1     |
      | HTTP      | ksuid       | 1     |
      | HTTP      | ksuid       | 2     |
      | HTTP      | ulid        | 1     |
      | HTTP      | ulid        | 2     |
      | HTTP      | xid         | 1     |
      | HTTP      | xid         | 2     |
      | HTTP      | snowflake   | 1     |
      | HTTP      | snowflake   | 2     |
      | HTTP      | nanoid      | 1     |
      | HTTP      | nanoid      | 2     |
      | HTTP      | typeid      | 1     |
      | HTTP      | typeid      | 2     |

    @grpc
    Examples: gRPC
      | transport | application | count |
      | gRPC      | uuid        | 1     |
      | gRPC      | uuid        | 2     |
      | gRPC      | uuid_alias  | 1     |
      | gRPC      | ksuid       | 1     |
      | gRPC      | ksuid       | 2     |
      | gRPC      | ulid        | 1     |
      | gRPC      | ulid        | 2     |
      | gRPC      | xid         | 1     |
      | gRPC      | xid         | 2     |
      | gRPC      | snowflake   | 1     |
      | gRPC      | snowflake   | 2     |
      | gRPC      | nanoid      | 1     |
      | gRPC      | nanoid      | 2     |
      | gRPC      | typeid      | 1     |
      | gRPC      | typeid      | 2     |

  Scenario Outline: Generate maximum identifiers for existing applications
    When I request to generate identifiers with <transport>:
      | application | uuid |
      | count       | 2    |
    Then I should receive generated identifiers from <transport>:
      | application | uuid |
      | count       | 2    |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Generate too many identifiers for existing applications
    When I request to generate identifiers with <transport>:
      | application | uuid |
      | count       | 3    |
    Then I should receive an invalid argument error from <transport>

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Generate identifiers for missing applications
    When I request to generate identifiers with <transport>:
      | application | <application> |
      | count       | <count>       |
    Then I should receive a not found error from <transport>

    @http
    Examples: HTTP
      | transport | application  | count |
      | HTTP      | not_found    | 1     |
      | HTTP      | invalid_kind | 1     |

    @grpc
    Examples: gRPC
      | transport | application  | count |
      | gRPC      | not_found    | 1     |
      | gRPC      | invalid_kind | 1     |
