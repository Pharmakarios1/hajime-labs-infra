resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = "Production"
  }

}


# public subnet A
resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = var.availability_zones[0]


  tags = {
    Name = "${var.project_name}-public-a"
    Tier = "public"
  }

}

# public subnet B
resource "aws_subnet" "public_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.20.0/24"
  availability_zone = var.availability_zones[1]


  tags = {
    Name = "${var.project_name}-public-b"
    Tier = "public"
  }

}


# ---------------Private Subnets---------
resource "aws_subnet" "private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = var.availability_zones[0]
  tags = {
    Name = "${var.project_name}-web-01"

    Tier = "private"
  }
}


resource "aws_subnet" "private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = var.availability_zones[1]

  tags = {
    Name = "${var.project_name}-web-02"

    Tier = "private"
  }

}

resource "aws_subnet" "private_c" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.21.0/24"
  availability_zone = var.availability_zones[0]


  tags = {
    Name = "${var.project_name}-db-01"
    Tier = "private"
  }

}

resource "aws_subnet" "private_d" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.22.0/24"
  availability_zone = var.availability_zones[1]
  tags = {
    Name = "${var.project_name}-db-02"
    Tier = "private"
  }

}

# ------------------------igw------------------

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${var.project_name}-igw"
  }

}

# ----------------------public rt---------------
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

# -----------pub rt associa-----------------
resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id

}

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.public.id

}

# ----------------------NAT-GATEWAY-------------------

resource "aws_eip" "nat_a" {
  domain = "vpc"
  tags = {
    Name = "${var.project_name}-nat-eip-a"
  }
}

resource "aws_eip" "nat_b" {
  domain = "vpc"
  tags = {
    Name = "${var.project_name}-nat-eip-b"
  }
}


# ----------------------

resource "aws_nat_gateway" "nat_a" {
  allocation_id = aws_eip.nat_a.id
  subnet_id     = aws_subnet.public_a.id

  tags = {
    Name = "${var.project_name}-nat-a"

  }
  depends_on = [aws_internet_gateway.main]

}

resource "aws_nat_gateway" "nat_b" {
  allocation_id = aws_eip.nat_b.id
  subnet_id     = aws_subnet.public_b.id

  tags = {
    Name = "${var.project_name}-nat-b"

  }
  depends_on = [aws_internet_gateway.main]

}


# --------------private rt------------------


# WEB ROUTING - AZ A
resource "aws_route_table" "web_a" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_a.id
  }

  tags = {
    Name = "${var.project_name}-web-rt-a"
  }
}

# WEB ROUTING - AZ B
resource "aws_route_table" "web_b" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_b.id
  }

  tags = {
    Name = "${var.project_name}-web-rt-b"
  }
}

# ---------------db------------------

# DATABASE ROUTING - AZ A
resource "aws_route_table" "db_a" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-db-rt-a"
  }
}

# DATABASE ROUTING - AZ B
resource "aws_route_table" "db_b" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-db-rt-b"
  }
}


# -------------------------web sub ass----------------
# WEB SUBNET ASSOCIATIONS
resource "aws_route_table_association" "web_a" {
  subnet_id      = aws_subnet.private_a.id
  route_table_id = aws_route_table.web_a.id
}

resource "aws_route_table_association" "web_b" {
  subnet_id      = aws_subnet.private_b.id
  route_table_id = aws_route_table.web_b.id
}
# -------------------------db sub ass-----------------
# DATABASE SUBNET ASSOCIATIONS
resource "aws_route_table_association" "db_a" {
  subnet_id      = aws_subnet.private_c.id
  route_table_id = aws_route_table.db_a.id
}

resource "aws_route_table_association" "db_b" {
  subnet_id      = aws_subnet.private_d.id
  route_table_id = aws_route_table.db_b.id
}




