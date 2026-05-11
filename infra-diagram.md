```mermaid
graph TB
    user["🧑‍💻 User"]

    subgraph AWS["☁️ AWS"]

        igw["🌐 IGW"]

        subgraph VPC["🔲 VPC 10.0.0.0/16"]

            subgraph Public["🟢 Public Subnets"]
                alb["⚖️ ALB"]
                ec2["🖥️ EC2"]
            end

            subgraph Private["🟠 Private Subnets"]
                rds["🛢️ RDS MySQL"]
            end

        end

        s3["📦 S3"]
        iam["🔑 IAM Role"]
        cw["📊 CloudWatch"]

    end

    user --> igw
    igw --> alb
    alb --> ec2
    ec2 --> rds
    ec2 -.-> s3
    iam -.-> ec2
    cw -.-> ec2

    classDef vpcStyle fill:#e8f4fd,stroke:#1976d2,stroke-width:2px
    classDef publicStyle fill:#e8f5e9,stroke:#388e3c,stroke-width:1px
    classDef privateStyle fill:#fff3e0,stroke:#f57c00,stroke-width:1px
    classDef awsStyle fill:#fafafa,stroke:#ff9900,stroke-width:2px

    class VPC vpcStyle
    class Public publicStyle
    class Private privateStyle
    class AWS awsStyle
```
