*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    String
Library    DateTime
Library    BuiltIn
Library    OperatingSystem

# Keyword common
Resource    ${CURDIR}/../keyword/common/common.robot

# Variable
Variables    ${CURDIR}/setting/common_setting.yaml

# Locator

# Page
Resource    ${CURDIR}/../keyword/ui/pages/login_page.robot

# Features
Resource    ${CURDIR}/../keyword/ui/feature/login_feature.robot