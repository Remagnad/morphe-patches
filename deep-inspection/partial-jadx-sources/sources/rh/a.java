package rh;

import android.os.Bundle;
import th.e;
import th.f;
import th.g;
import th.h;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f21767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f21768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f21769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f21770d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f21771e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f21772f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f21773g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final th.b f21774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f21775i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f21776j;

    public a(Bundle bundle) {
        th.b gVar;
        if (bundle.containsKey("key_command_id")) {
            this.f21767a = bundle.getString("key_command_id");
        }
        if (bundle.containsKey("key_title")) {
            this.f21768b = bundle.getString("key_title");
        }
        if (bundle.containsKey("key_subtitle")) {
            this.f21769c = bundle.getString("key_subtitle");
        }
        if (bundle.containsKey("key_pacakge_name")) {
            this.f21770d = bundle.getString("key_pacakge_name");
        }
        if (bundle.containsKey("key_for_target")) {
            bundle.getString("key_for_target");
        }
        if (bundle.containsKey("key_classification")) {
            this.f21771e = bundle.getString("key_classification");
        }
        if (bundle.containsKey("key_category")) {
            this.f21772f = bundle.getString("key_category");
        }
        if (bundle.containsKey("key_subcategory")) {
            this.f21773g = bundle.getString("key_subcategory");
        }
        if (bundle.containsKey("key_launch_intent")) {
        }
        if (bundle.containsKey("key_custom_config_component")) {
            bundle.getString("key_custom_config_component");
        }
        if (bundle.containsKey("key_status_text")) {
            this.f21776j = bundle.getString("key_status_text");
        }
        if (bundle.containsKey("key_status_code")) {
            bundle.getString("key_status_code");
        }
        if (bundle.containsKey("key_template")) {
            Bundle bundle2 = bundle.getBundle("key_template");
            th.b bVar = th.b.f23063b;
            if (bundle2 != null) {
                int i6 = bundle2.getInt("key_template_type", 0);
                try {
                    if (i6 != 1) {
                        if (i6 == 2) {
                            gVar = new g(bundle2);
                        } else if (i6 == 3) {
                            gVar = new f(bundle2);
                        } else if (i6 == 5) {
                            gVar = new e(bundle2);
                        } else if (i6 == 6) {
                            gVar = new h(bundle2);
                        } else if (i6 == 7) {
                            gVar = new th.c(bundle2);
                        }
                        bVar = gVar;
                    } else {
                        bVar = th.b.f23062a;
                    }
                } catch (Exception unused) {
                }
            }
            this.f21774h = bVar;
        }
        if (bundle.containsKey("key_status")) {
            this.f21775i = bundle.getInt("key_status");
        }
        if (bundle.containsKey("key_icon_res_id")) {
            bundle.getInt("key_icon_res_id");
        }
    }
}
