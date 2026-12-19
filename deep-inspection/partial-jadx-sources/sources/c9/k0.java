package c9;

import android.content.Intent;
import android.net.Uri;
import android.os.Parcel;
import android.util.Base64;
import com.android.systemui.plugins.WeatherData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.data.SharedDataConstants;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class k0 extends j0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4227e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f4228h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f4229i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f4230j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f4231k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f4232l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4233m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f4234n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f4235o;

    public k0(int i6) {
        this.f4227e = i6;
        if (i6 == 1) {
            this.f4228h = "ObjectId";
            this.f4229i = "phoneNumber";
            this.f4230j = "date";
            this.f4231k = SALogging.Constants.Detail.KEY_TYPE;
            this.f4232l = "body";
            this.f4233m = "contactName";
            this.f4234n = ParserConstants.ATTR_ICON;
            this.f4235o = "tagIcon";
            return;
        }
        if (i6 != 2) {
            this.f4228h = "ObjectId";
            this.f4229i = "contactName";
            this.f4230j = "phoneNumber";
            this.f4231k = "email";
            this.f4232l = "extensions";
            this.f4233m = "photoImage";
            this.f4234n = "photoIcon";
            this.f4235o = "ObjectActions";
            return;
        }
        this.f4228h = "ObjectId";
        this.f4229i = ParserConstants.ATTR_ICON;
        this.f4230j = "iconTintColor";
        this.f4231k = WeatherData.DESCRIPTION_KEY;
        this.f4232l = "menuName";
        this.f4233m = "menuPath";
        this.f4234n = "-1";
        this.f4235o = "commandUri";
    }

    public final d b(JSONObject jSONObject) {
        int i6 = this.f4227e;
        String str = this.f4234n;
        String str2 = this.f4228h;
        String str3 = this.f4229i;
        String str4 = this.f4230j;
        String str5 = this.f4231k;
        String str6 = this.f4232l;
        String str7 = this.f4233m;
        String str8 = this.f4235o;
        switch (i6) {
            case 0:
                h hVar = new h();
                try {
                    jSONObject.getLong(str2);
                    if (jSONObject.has(str3)) {
                        String string = jSONObject.getString(str3);
                        gi.k.l(string, "jsonObject.getString(JSON_NAME_CONTACT_NAME)");
                        hVar.f4204a = string;
                    }
                    if (jSONObject.has(str)) {
                        hVar.f4210g = Uri.parse(jSONObject.getString(str));
                    }
                    if (jSONObject.has(str4)) {
                        String string2 = jSONObject.getString(str4);
                        gi.k.l(string2, "jsonObject.getString(JSON_NAME_PHONE_NUMBER)");
                        hVar.f4194n = string2;
                    }
                    if (jSONObject.has(str5)) {
                        String string3 = jSONObject.getString(str5);
                        gi.k.l(string3, "jsonObject.getString(JSON_NAME_EMAIL)");
                        hVar.f4195o = string3;
                    }
                    if (jSONObject.has(str6)) {
                        String string4 = jSONObject.getString(str6);
                        gi.k.l(string4, "jsonObject.getString(JSON_NAME_EXTENSIONS)");
                        hVar.f4196p = string4;
                    }
                    if (jSONObject.has(str7)) {
                        Uri.parse(jSONObject.getString(str7));
                    }
                    Intent intentA = a(jSONObject);
                    hVar.f4212i = intentA;
                    if (intentA != null) {
                        intentA.addFlags(268468224);
                    }
                    if (jSONObject.has(str8)) {
                        JSONArray jSONArray = jSONObject.getJSONArray(str8);
                        int length = jSONArray.length();
                        for (int i10 = 0; i10 < length; i10++) {
                            JSONObject jSONObject2 = jSONArray.getJSONObject(i10);
                            String string5 = jSONObject2.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                            byte[] bArrDecode = Base64.decode(jSONObject2.getString("intent_str"), 0);
                            gi.k.l(bArrDecode, "decode(intentStr, 0)");
                            Parcel parcelObtain = Parcel.obtain();
                            parcelObtain.unmarshall(bArrDecode, 0, bArrDecode.length);
                            parcelObtain.setDataPosition(0);
                            Intent intent = new Intent();
                            intent.readFromParcel(parcelObtain);
                            parcelObtain.recycle();
                            String string6 = jSONObject2.getString("icon_uri");
                            gi.k.l(string6, "action.getString(\"icon_uri\")");
                            Uri uri = Uri.parse(string6);
                            gi.k.l(uri, "parse(this)");
                            String string7 = jSONObject2.getString("content_description");
                            gi.k.l(string5, "title");
                            if (string5.length() > 0) {
                                ArrayList arrayList = hVar.f4197q;
                                a aVar = new a();
                                aVar.f4171a = string5;
                                aVar.f4174d = intent;
                                aVar.f4172b = uri;
                                gi.k.l(string7, "contentDescription");
                                aVar.f4173c = string7;
                                arrayList.add(aVar);
                            }
                        }
                    }
                } catch (JSONException e3) {
                    LogTagBuildersKt.debug(this, "Fail to parse: " + e3);
                }
                return hVar;
            case 1:
                q qVar = new q();
                try {
                    jSONObject.getLong(str2);
                    if (jSONObject.has(str7)) {
                        String string8 = jSONObject.getString(str7);
                        gi.k.l(string8, "jsonObject.getString(JSON_NAME_CONTACT_NAME)");
                        qVar.f4204a = string8;
                    }
                    if (jSONObject.has(str)) {
                        qVar.f4210g = Uri.parse(jSONObject.getString(str));
                    }
                    if (jSONObject.has(str3)) {
                        String string9 = jSONObject.getString(str3);
                        gi.k.l(string9, "jsonObject.getString(JSON_NAME_PHONE_NUMBER)");
                        qVar.f4249n = string9;
                    }
                    if (jSONObject.has(str4)) {
                        qVar.f4250o = jSONObject.getLong(str4);
                    }
                    if (jSONObject.has(str5)) {
                        gi.k.l(jSONObject.getString(str5), "jsonObject.getString(JSON_NAME_TYPE)");
                    }
                    if (jSONObject.has(str6)) {
                        String string10 = jSONObject.getString(str6);
                        gi.k.l(string10, "jsonObject.getString(JSON_NAME_BODY)");
                        qVar.f4251p = string10;
                    }
                    if (jSONObject.has(str8)) {
                        qVar.f4252q = Uri.parse(jSONObject.getString(str8));
                    } else {
                        qVar.f4249n = "";
                    }
                    Intent intentA2 = a(jSONObject);
                    qVar.f4212i = intentA2;
                    if (intentA2 != null) {
                        intentA2.addFlags(268468224);
                    }
                    break;
                } catch (JSONException e10) {
                    LogTagBuildersKt.debug(this, "Fail to parse: " + e10);
                }
                return qVar;
            default:
                p pVar = new p();
                try {
                    jSONObject.getLong(str2);
                    Uri uri2 = jSONObject.has(str3) ? Uri.parse(jSONObject.getString(str3)) : null;
                    pVar.f4210g = uri2;
                    if (uri2 != null && jSONObject.has(str4)) {
                        jSONObject.getInt(str4);
                    }
                    if (jSONObject.has(str5)) {
                        String string11 = jSONObject.getString(str5);
                        gi.k.l(string11, "jsonObject.getString(JSON_NAME_DESCRIPTION)");
                        pVar.f4205b = string11;
                    }
                    if (jSONObject.has(str6)) {
                        String string12 = jSONObject.getString(str6);
                        gi.k.l(string12, "jsonObject.getString(JSON_NAME_MENU_NAME)");
                        pVar.f4204a = string12;
                    }
                    if (jSONObject.has(str7)) {
                        String string13 = jSONObject.getString(str7);
                        gi.k.l(string13, "jsonObject.getString(JSON_NAME_MENU_PATH)");
                        pVar.f4209f = string13;
                    }
                    if (jSONObject.has(str8)) {
                        String string14 = jSONObject.getString(str8);
                        gi.k.l(string14, "jsonObject.getString(JSON_NAME_COMMAND_URI)");
                        pVar.f4213j = string14;
                    }
                    Intent intentA3 = a(jSONObject);
                    pVar.f4212i = intentA3;
                    if (intentA3 != null) {
                        intentA3.addFlags(268468224);
                    }
                    break;
                } catch (JSONException e11) {
                    LogTagBuildersKt.debug(this, "Fail to parse: " + e11);
                }
                return pVar;
        }
    }
}
