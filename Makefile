#
# Copyright (C) 2022-2026 Objectos Software LTDA.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

#
# Objectos HTML
#

## Coordinates
GROUP_ID := br.com.objectos
ARTIFACT_ID := objectos.html
VERSION := 0.11.0-SNAPSHOT
MODULE := $(ARTIFACT_ID)

## javac --release option
JAVA_RELEASE := 25

## Maven interop
REMOTE_REPOS := https://repo.maven.apache.org/maven2

## Dependencies
SLF4J_NOP := org.slf4j/slf4j-nop/2.0.17
TESTNG := org.testng/testng/7.11.0
OPENTEST4J := org.opentest4j/opentest4j/1.3.0

# Delete the default suffixes
.SUFFIXES:

#
# html
#

.PHONY: all
all: test

include make/java-core.mk

#
# html@clean
#

include make/common-clean.mk

#
# html@compile
#

include make/java-compile.mk

#
# html@test-compile
#

## test compile deps
TEST_COMPILE_DEPS := $(TESTNG)

include make/java-test-compile.mk

#
# html@test
#

## test main class
TEST_MAIN := objectos.html.RunTests

## test runtime dependencies
TEST_RUNTIME_DEPS := $(SLF4J_NOP)
TEST_RUNTIME_DEPS += $(OPENTEST4J)

## test modules
TEST_ADD_MODULES := org.testng
TEST_ADD_MODULES += org.slf4j
TEST_ADD_MODULES += com.google.gson
TEST_ADD_MODULES += jdk.unsupported
TEST_ADD_MODULES += org.opentest4j

## test --add-exports
TEST_ADD_EXPORTS := objectos.html/objectox.html=org.testng
TEST_ADD_EXPORTS += objectos.html/objectox.html.attr=org.testng
TEST_ADD_EXPORTS += objectos.html/objectox.html.elem=org.testng
TEST_ADD_EXPORTS += objectos.html/objectox.html.format=org.testng
TEST_ADD_EXPORTS += objectos.html/objectox.html.markup=org.testng
TEST_ADD_EXPORTS += objectos.html/objectox.html.stream=org.testng

## test --add-reads
TEST_ADD_READS := objectos.html=org.testng
TEST_ADD_READS += objectos.html=org.slf4j

include make/java-test.mk

#
# html@javadoc
#

JAVADOC_SNIPPET_PATH := $(TEST)

include make/java-javadoc.mk

#
# html@jar
#

include make/java-jar.mk

#
# html@install
#

include make/java-install.mk

#
# html@source-jar
#

include make/java-source-jar.mk

#
# html@pom
#

## pom template
define POM_TMPL =
<?xml version="1.0" encoding="UTF-8"?>
<!--

    Copyright (C) 2022-2026 Objectos Software LTDA.

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.

-->
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">

	<modelVersion>4.0.0</modelVersion>

	<groupId>$(GROUP_ID)</groupId>
	<artifactId>$(ARTIFACT_ID)</artifactId>
	<version>$(VERSION)</version>
	<name>$(GROUP_ID):$(ARTIFACT_ID)</name>

	<description>
	Objectos HTML allows you to declare and generate HTML using only Java.
	</description>

	<url>https://www.objectos.com.br/</url>

	<inceptionYear>2022</inceptionYear>

	<licenses>
		<license>
			<name>The Apache License, Version 2.0</name>
			<url>https://www.apache.org/licenses/LICENSE-2.0</url>
			<distribution>repo</distribution>
		</license>
	</licenses>

	<scm>
		<connection>scm:git:git://github.com/objectos/objectos.html.git</connection>
		<developerConnection>scm:git:ssh://git@github.com/objectos/objectos.html.git</developerConnection>
		<url>https://github.com/objectos/objectos.html</url>
		<tag>HEAD</tag>
	</scm>

	<organization>
		<name>Objectos Software LTDA</name>
		<url>https://www.objectos.com.br/</url>
	</organization>

	<developers>
		<developer>
			<id>objectos</id>
			<name>Objectos Software LTDA</name>
			<email>opensource@objectos.com.br</email>
			<organization>Objectos Software LTDA</organization>
			<organizationUrl>https://www.objectos.com.br/</organizationUrl>
		</developer>
	</developers>

</project>
endef

## mk-pom function
mk-pom = $(call POM_TMPL)

include make/java-pom.mk

#
# Publisher API secrets
#

## - PUBLISHER_API_GPG_KEY
## - PUBLISHER_API_GPG_PASSPHRASE
## - PUBLISHER_API_USERNAME
## - PUBLISHER_API_PASSWORD
-include $(HOME)/.config/objectos/publisher-api-config.mk

#
# html@publish
#

include make/java-publisher-api.mk

#
# GH secrets
#

## - GH_TOKEN
-include $(HOME)/.config/objectos/gh-config.mk

#
# html@gh-release
#

include make/gh-release.mk

#
# html@eclipse
#

include make/java-eclipse.mk
