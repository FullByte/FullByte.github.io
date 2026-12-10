---
date: 2023-12-22
modified: 2023-12-22
description: MQTT publish/subscribe semantics, Unified Namespace design and distinctions between brokers and managed IoT services.
tags:
- Tech
- Hardware
---

# MQTT broker

MQTT clients publish messages to topics and subscribe to topic filters through a broker. A client can do both. Publishers do not need to know the subscribers, which makes adding consumers easier, but introduces broker operation, access control and message-delivery decisions.

A Unified Namespace (UNS) is an architectural approach, not an MQTT feature or a requirement to publish every piece of data. It gives shared meaning to topic names, payload schemas and asset context so applications can consume relevant information consistently. Decide which data belongs there, who can access it and how stale values are identified.

![mqtt dataflow](_mqtt-dataflow.drawio.svg)

## Delivery and state

| Feature | Meaning |
|---------|---------|
| QoS 0 | At most once: a message can be lost. |
| QoS 1 | At least once: duplicates can occur, so consumers may need deduplication. |
| QoS 2 | Exactly once at the MQTT protocol delivery level; not a guarantee that a business operation executes exactly once. |
| Retained message | The broker stores the latest retained message for a topic and delivers it to matching new subscribers. This is not a full event history. |
| Persistent session | Can retain subscriptions and eligible queued messages while a client is disconnected, subject to session settings and broker limits. |
| Last Will | A message registered by a client for the broker to publish after an unexpected disconnect, according to the connection's Will settings. |

Publish and subscribe QoS, supported protocol versions and broker capabilities all matter. Not every broker supports every row: for example, RabbitMQ's MQTT plugin supports QoS 0 and 1, not QoS 2.

## Architecture considerations

Reliability depends on broker availability, storage/persistence settings, reconnect behavior and how applications handle duplicates or missing data. A logically central broker can be implemented as a cluster; clustering alone does not guarantee lossless delivery.

Size the system for message rate, payload size, connected clients, subscription fan-out and offline queues. For maintainability, document topic naming, schema versions, units, timestamps and ownership. Authentication and topic-level authorization determine who may publish and consume each part of the namespace.

## MQTT Broker

Self-hosted brokers and broker implementations with MQTT support:

- [EMQX](https://github.com/emqx/emqx)
- [HiveMQ](https://www.hivemq.com/)
- [Mosquitto](https://mosquitto.org/)
- [RabbitMQ](https://www.rabbitmq.com/docs/mqtt), with its MQTT plugin enabled
- [VerneMQ](https://vernemq.com/)
- [Apache ActiveMQ Classic](https://activemq.apache.org/components/classic/documentation/mqtt), with an MQTT transport connector
- [Moquette](https://github.com/moquette-io/moquette)

## Related platforms and historical entries

[Apache Kafka](https://kafka.apache.org/intro) is an event-streaming platform, not a native MQTT broker. MQTT clients need a broker/bridge or connector to exchange data with Kafka.

AWS IoT Core is a managed IoT service with MQTT support. [Azure IoT Hub's classic MQTT connection profile](https://learn.microsoft.com/en-us/azure/iot-hub/iot-mqtt-connect-to-iot-hub) uses predefined topics and is not a general-purpose pub/sub broker. Its MQTT v5 profile is a separate preview with different capabilities; do not assume it removes every classic-profile limitation.

Google Cloud IoT Core was retired on **16 August 2023**, so it is not an option for new deployments. Google's current [connected-device architecture guidance](https://cloud.google.com/architecture/connected-devices/iot-platform-product-architecture) describes other approaches.

The original list also included Apollo and IBM Watson IoT Platform. They are historical entries, not current recommendations in this comparison.
