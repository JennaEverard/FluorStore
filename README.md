# FluorStore: Fluorite Database

**Webapp is not yet live - expected launch: Feb 2027**

> FluorStore is a front-end webapp for managing the Stony Brook/LDEO FRES Fluorite Project Database. To access and visualize the data, please visit the partner application FluorXplore.

## ⛰︎ About the Database

Data related to the FRES project are stored in a MySQL relational database. There are two levels to the database:
1. **Public:** Information about sampling locations and the samples collected. Tables with this information can be queried by anyone.
2. **Private:** Data measured on samples (ie REE measurements, U/Pb ages, He isotopes). Access to this data is restricted. If you believe you should have access and don't have a login, email Jenna (jenna.everard@columbia.edu) to set up a username and password.

A schematic showing how the database is structured is shown below. Dashed relations and faded tables are in progress of being implemented.

<p align="middle">
  <img src="/README%20images/db_info.png" width="100%">
</p>

## ⛰︎ How to Use FluorStore

> Logging In

In order to submit any data, you need to be logged in with approved credentials. Once you click submit, the application will inform you whether you have successfully logged in or not, as shown below:

<p align="middle">
  <img src="/README%20images/login.png" width="55%">
</p>

> Adding Sample Site Data

1. **Identification:** Add the name, ID, and mining district, for your sample site. The ID should be a 2-5 character identifier that can be used as a prefix when naming samples from that site. For example, if my sample site is named "Gonzales Project Mine", my ID might be "GP".
2. **Administrative Location:** The city/county/state/country information. If this is a non-US sample site, the program does allow you to leave city and county blank. Note that these are the **only** inputs that can be left blank

<p align="middle">
  <img src="/README%20images/samplesite_1.png" width="75%">
</p>

3. **Precise Location:** Latitude and longitude to precisely describe where sample site is. You can either enter these values manually OR zoom/navigate on the map inset and click your location. The latitude/longitude fields will update accordingly when you click. Similarly, if you manually enter values, you should see this location pop up on the map.
4. **Geology:** Describe the geologic context (ie host rock, local formation names) and tectonic context (ie faults, past/present activity)

<p align="middle">
  <img src="/README%20images/samplesite_2.png" width="75%">
</p>

5. **Mining History:** Since most of these are historic mine sites, we also ask that you research and add in information about mined commodities, when the mine was last operational (year only), who the mine was operated by (or unknown if not known), whether the sample site is currently public or private access, and, if the latter, who currently owns the mine/sample site (or unknown if not known).
6. **Submit Input:** This button will only work if you are logged in with proper credentials.

<p align="middle">
  <img src="/README%20images/samplesite_3.png" width="75%">
</p>

> Adding Sample Data

All samples must be associated with a sample site. The first input asks you for the corresponding sample site ID, but it will only give you the options of existing sample site IDs. If you don't see the correct one for your sample, you need to return to the sample site tab and add your sample site to the database first!

The sample ID should be an integer number. This makes pairing samples to data simpler as this integer will be combined with the sample site code (ie GP-1, GP-2, etc). If you wish to give your sample a more descriptive name, you may do so in the "Full Name" field.

You must also add information about the main mineral (either the main mineral present or the reason the sample was collected), the color, and a more complete description.

<p align="middle">
  <img src="/README%20images/sample.png" width="75%">
</p>

## ⛰︎ Copyright

   Copyright 2026 ✽ Jenna Everard ✽ jenna.everard@columbia.edu

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.

