@map
Feature: Map identifiers

  Scenario Outline: Map existing identifiers
    When I request to map identifiers with <transport>:
      | application | <application> |
      | request     | <request>     |
    Then I should receive mapped identifiers from <transport>:
      | results | <results> |

    @http
    Examples: HTTP
      | transport | application | request   | results               |
      | HTTP      | uuid        | req1      | req1:resp1            |
      | HTTP      | uuid        | req1,req2 | req1:resp1,req2:resp2 |
      | HTTP      | uuid        | req2,req1 | req2:resp2,req1:resp1 |
      | HTTP      | uuid        | req1,req1 | req1:resp1,req1:resp1 |
      | HTTP      | ulid        | req1      | req1:ulid_resp1       |

    @grpc
    Examples: gRPC
      | transport | application | request   | results               |
      | gRPC      | uuid        | req1      | req1:resp1            |
      | gRPC      | uuid        | req1,req2 | req1:resp1,req2:resp2 |
      | gRPC      | uuid        | req2,req1 | req2:resp2,req1:resp1 |
      | gRPC      | uuid        | req1,req1 | req1:resp1,req1:resp1 |
      | gRPC      | ulid        | req1      | req1:ulid_resp1       |

  Scenario Outline: Map maximum identifiers
    When I request to map 2 identifiers with <transport>:
      | application | uuid |
    Then I should receive 2 unmapped identifiers from <transport>

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Map too many identifiers
    When I request to map 3 identifiers with <transport>:
      | application | uuid |
    Then I should receive an invalid argument error from <transport>

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |

  Scenario Outline: Map non existing identifiers
    When I request to map identifiers with <transport>:
      | application | uuid      |
      | request     | <request> |
    Then I should receive mapped identifiers from <transport>:
      | results | <results> |

    @http
    Examples: HTTP
      | transport | request   | results          |
      | HTTP      | req3      | req3:            |
      | HTTP      | req1,req3 | req1:resp1,req3: |

    @grpc
    Examples: gRPC
      | transport | request   | results          |
      | gRPC      | req3      | req3:            |
      | gRPC      | req1,req3 | req1:resp1,req3: |

  Scenario Outline: Map identifiers for a missing application
    When I request to map identifiers with <transport>:
      | application | not_found |
      | request     | req1      |
    Then I should receive a not found error from <transport>

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |
