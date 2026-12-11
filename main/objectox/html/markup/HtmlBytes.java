/*
 * Copyright (C) 2015-2026 Objectos Software LTDA.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package objectox.html.markup;

public final class HtmlBytes {

  // document

  public static final byte DOCTYPE = -128;

  // element

  public static final byte ELEMSTR8 = -127;
  public static final byte ELEMVOID8 = -126;

  // attributes

  public static final byte ATTRIBUTE88 = -125;
  public static final byte ATTRIBUTE816 = -124;
  public static final byte ATTRIBUTE824 = -123;
  public static final byte BOOLEAN8 = -122;

  // fragment

  public static final byte FRAGSTR = -121;
  public static final byte FRAGEND = -120;

  // testable

  public static final byte THEADING8 = -119;
  public static final byte THEADING16 = -118;
  public static final byte THEADING24 = -117;
  public static final byte TCELL8 = -116;
  public static final byte TCELL16 = -115;
  public static final byte TCELL24 = -114;
  public static final byte TITEM8 = -113;
  public static final byte TITEM16 = -112;
  public static final byte TITEM24 = -111;
  public static final byte TPROP8 = -110;
  public static final byte TPROP16 = -109;
  public static final byte TPROP24 = -108;
  public static final byte TROW = -107;
  public static final byte TLIST = -106;

  // text

  public static final byte TEXT8 = -105;
  public static final byte TEXT16 = -104;
  public static final byte TEXT24 = -103;

  // raw

  public static final byte RAW8 = -102;
  public static final byte RAW16 = -101;
  public static final byte RAW24 = -100;

  // contents

  public static final byte VALUES8 = -99;
  public static final byte VALUES16 = -98;
  public static final byte VALUES24 = -97;

  // xelement

  public static final byte xELEMSTR8 = -96;
  public static final byte xELEMVOID8 = -95;

  // xattributes

  public static final byte xATTRIBUTE88 = -94;
  public static final byte xATTRIBUTE816 = -93;
  public static final byte xATTRIBUTE824 = -92;
  public static final byte xBOOLEAN8 = -91;

  // xfragment

  public static final byte xFRAGSTR = -90;

  // xtestable

  public static final byte xTHEADING8 = -89;
  public static final byte xTHEADING16 = -88;
  public static final byte xTHEADING24 = -87;
  public static final byte xTCELL8 = -86;
  public static final byte xTCELL16 = -85;
  public static final byte xTCELL24 = -84;
  public static final byte xTITEM8 = -83;
  public static final byte xTITEM16 = -82;
  public static final byte xTITEM24 = -81;
  public static final byte xTPROP8 = -80;
  public static final byte xTPROP16 = -79;
  public static final byte xTPROP24 = -78;
  public static final byte xTROW = -77;
  public static final byte xTLIST = -76;

  // otestable

  public static final byte oTHEADING8 = -75;
  public static final byte oTHEADING16 = -74;
  public static final byte oTHEADING24 = -73;
  public static final byte oTCELL8 = -72;
  public static final byte oTCELL16 = -71;
  public static final byte oTCELL24 = -70;
  public static final byte oTITEM8 = -69;
  public static final byte oTITEM16 = -68;
  public static final byte oTITEM24 = -67;
  public static final byte oTPROP8 = -66;
  public static final byte oTPROP16 = -65;
  public static final byte oTPROP24 = -64;

  // xtext

  public static final byte xTEXT8 = -63;
  public static final byte xTEXT16 = -62;
  public static final byte xTEXT24 = -61;

  // xraw

  public static final byte xRAW8 = -60;
  public static final byte xRAW16 = -59;
  public static final byte xRAW24 = -58;

  private HtmlBytes() {}

}
