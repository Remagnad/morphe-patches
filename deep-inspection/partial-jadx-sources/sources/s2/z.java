package s2;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.XmlResourceParser;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;
import androidx.preference.PreferenceScreen;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f21916a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f21917b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SharedPreferences f21918c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public SharedPreferences.Editor f21919d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21920e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f21921f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public PreferenceScreen f21922g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f21923h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public w f21924i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public x f21925j;

    public z(Context context) {
        this.f21916a = context;
        this.f21921f = context.getPackageName() + "_preferences";
    }

    public final Preference a(CharSequence charSequence) {
        PreferenceScreen preferenceScreen = this.f21922g;
        if (preferenceScreen == null) {
            return null;
        }
        return preferenceScreen.Y(charSequence);
    }

    public final SharedPreferences.Editor b() {
        if (!this.f21920e) {
            return c().edit();
        }
        if (this.f21919d == null) {
            this.f21919d = c().edit();
        }
        return this.f21919d;
    }

    public final SharedPreferences c() {
        Context context;
        if (this.f21918c == null && (context = this.f21916a) != null) {
            this.f21918c = context.getSharedPreferences(this.f21921f, 0);
        }
        return this.f21918c;
    }

    public final PreferenceScreen d(Context context, int i6, PreferenceScreen preferenceScreen) {
        this.f21920e = true;
        v vVar = new v(context, this);
        XmlResourceParser xml = context.getResources().getXml(i6);
        try {
            PreferenceGroup preferenceGroupC = vVar.c(xml, preferenceScreen);
            xml.close();
            PreferenceScreen preferenceScreen2 = (PreferenceScreen) preferenceGroupC;
            preferenceScreen2.t(this);
            SharedPreferences.Editor editor = this.f21919d;
            if (editor != null) {
                editor.apply();
            }
            this.f21920e = false;
            return preferenceScreen2;
        } catch (Throwable th2) {
            xml.close();
            throw th2;
        }
    }
}
