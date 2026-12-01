#================================================================================================================================
# Copyright 2026  SynthWorks Design Inc
# Licensed under the Apache License, Version 2.0 (the "License"); you may not use this file except in compliance with the License.
# You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0 and in the provided file LICENSE.
#
# Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on
# an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and limitations under the License.
#================================================================================================================================
# run.pro
include ../../script/sim_init.pro
BuildName regression_bitvis_vip_axistream

TestSuite bitvis_vip_axistream
ChangeWorkingDirectory ../tb/maintenance_tb

library  tb_bitvis_vip_axistream
analyze  axis_fifo.vhd
analyze  axistream_th.vhd

RunTest  axistream_bfm_tb.vhd
RunTest  axistream_bfm_slv_array_tb.vhd
RunTest  axistream_vvc_tb.vhd
if {$::osvvm::ToolVendor eq "Aldec"} {
  ExpectedStatus FAILED -8 -15 484 "Timing differences and unwanted activity does not happen"
}
if {$::osvvm::ToolVendor eq "Siemens"} {
  ExpectedStatus FAILED 0 0 430 "Timing differences and unwanted activity does not happen"
}
RunTest  axistream_vvc_slv_array_tb.vhd
RunTest  axistream_vvc_multiple_tb.vhd
RunTest  axistream_vvc_width_tb.vhd
