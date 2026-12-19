package x4;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.samsung.android.knox.SemEnterpriseDeviceManager;
import f.h0;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class j implements LogTag {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static j f25162l;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f25163e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f25164h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25165i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f25166j = true;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final h0 f25167k = new h0(1, this);

    public final void a(Context context) {
        SharedPreferences sharedPreferences;
        SharedPreferences.Editor editorEdit;
        SharedPreferences.Editor editorPutBoolean;
        k.m(context, "context");
        SemEnterpriseDeviceManager semEnterpriseDeviceManager = SemEnterpriseDeviceManager.getInstance(context);
        Bundle applicationRestrictions = semEnterpriseDeviceManager != null ? semEnterpriseDeviceManager.getApplicationRestrictions(context.getPackageName()) : null;
        if (applicationRestrictions == null || applicationRestrictions.isEmpty()) {
            LogTagBuildersKt.info(this, "Restrictions: " + applicationRestrictions);
            this.f25164h = false;
            this.f25163e = false;
            return;
        }
        if (!applicationRestrictions.containsKey("restriction_app_suggestion")) {
            LogTagBuildersKt.info(this, "There's no restriction of restriction_app_suggestion");
            return;
        }
        Bundle bundle = applicationRestrictions.getBundle("restriction_app_suggestion");
        if (bundle != null) {
            if (bundle.containsKey("grayout")) {
                boolean z2 = bundle.getBoolean("grayout");
                this.f25164h = z2;
                LogTagBuildersKt.info(this, "Gray = " + z2);
            }
            if (bundle.containsKey("hide")) {
                boolean z3 = bundle.getBoolean("hide");
                this.f25163e = z3;
                LogTagBuildersKt.info(this, "Hide = " + z3);
            }
            if (bundle.containsKey("value")) {
                String string = bundle.getString("value");
                LogTagBuildersKt.info(this, "Value = " + string);
                if (k.d(string, "0")) {
                    this.f25165i = true;
                    this.f25166j = false;
                } else if (k.d(string, "1")) {
                    this.f25165i = true;
                    this.f25166j = true;
                } else {
                    this.f25165i = false;
                    this.f25166j = true;
                }
                LogTagBuildersKt.info(this, "Set = " + this.f25165i + ", Enabled = " + this.f25166j);
                if (!this.f25165i || (sharedPreferences = context.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0)) == null || (editorEdit = sharedPreferences.edit()) == null || (editorPutBoolean = editorEdit.putBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, this.f25166j)) == null) {
                    return;
                }
                editorPutBoolean.apply();
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "RestrictionsManager";
    }
}
