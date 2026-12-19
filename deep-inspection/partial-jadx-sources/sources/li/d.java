package li;

import android.content.Intent;
import android.os.Bundle;
import android.os.UserHandle;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f17113a = 0.5f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f17114b = 0.5f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f17115c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f17116d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17117e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f17118f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f17119g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Intent f17120h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public UserHandle f17121i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f17122j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Intent f17123k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public UserHandle f17124l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f17125m;

    public final Bundle a() {
        Bundle bundle = new Bundle();
        bundle.putInt("stage_position", -1);
        bundle.putFloat("stage_ratio", this.f17113a);
        bundle.putFloat("cell_ratio", this.f17114b);
        bundle.putInt("launch_task_id", -1);
        bundle.putParcelable("main_stage_intent", null);
        bundle.putParcelable("side_stage_intent", null);
        bundle.putParcelable("main_stage_user_handle", null);
        bundle.putParcelable("side_stage_user_handle", null);
        bundle.putInt("left_top_task_id", this.f17115c);
        bundle.putInt("right_bottom_task_id", this.f17116d);
        bundle.putInt("cell_task_id", this.f17117e);
        bundle.putInt("tap_task_id", this.f17119g);
        bundle.putParcelable("tap_intent", this.f17120h);
        bundle.putParcelable("tap_user_handle", this.f17121i);
        bundle.putParcelable("cell_stage_intent", null);
        bundle.putParcelable("cell_stage_user_handle", null);
        bundle.putBoolean("grouped_recent_vertically", this.f17122j);
        bundle.putParcelable("change_app_intent", this.f17123k);
        bundle.putParcelable("change_app_user_handle", this.f17124l);
        bundle.putInt("change_app_stage_type", this.f17125m);
        bundle.putInt("cell_stage_position", this.f17118f);
        bundle.putString("launch_from", null);
        return bundle;
    }
}
