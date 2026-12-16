@list
Feature: List configured applications

  Scenario Outline: List configured applications
    When I request to list applications with <transport>
    Then I should receive configured applications from <transport>:
      | generator_applications | uuid:uuid,uuid_alias:uuid,ksuid:ksuid,ulid:ulid,snowflake:snowflake,xid:xid,nanoid:nanoid,typeid:typeid,invalid_kind:invalid_kind |
      | mapper_applications    | uuid,ulid                                                                                                                         |
      | generator_kinds        | ksuid,nanoid,snowflake,typeid,ulid,uuid,xid                                                                                       |
      | generate_count         | 2                                                                                                                                 |
      | map_ids                | 2                                                                                                                                 |

    @http
    Examples: HTTP
      | transport |
      | HTTP      |

    @grpc
    Examples: gRPC
      | transport |
      | gRPC      |
