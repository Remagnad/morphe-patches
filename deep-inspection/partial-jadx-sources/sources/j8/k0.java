package j8;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f15030e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f15031h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f15032i;

    public k0(Context context) {
        gi.k.m(context, "context");
        this.f15030e = context;
        this.f15031h = "SCloudBnrManager";
        this.f15032i = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
    }

    public final void a(String str, i iVar, DisplayType displayType) {
        gi.k.m(str, "dirPath");
        gi.k.m(iVar, "listener");
        gi.k.m(displayType, "displayType");
        LogTagBuildersKt.infoToFile$default(this, this.f15030e, this.f15032i, "Backup called", null, 8, null);
        iVar.a(new h(this.f15030e, str, BnrUtils.SCLOUD_SOURCE).b(displayType, t.f.f22690y), false);
    }

    public final void b(String str, i iVar, DisplayType displayType) {
        gi.k.m(iVar, "listener");
        gi.k.m(displayType, "displayType");
        LogTagBuildersKt.infoToFile$default(this, this.f15030e, this.f15032i, "Restore called with " + displayType, null, 8, null);
        i0 i0Var = new i0(this.f15030e);
        DisplayType displayType2 = DisplayType.MAIN;
        iVar.a(displayType == displayType2 ? i0.a(i0Var, displayType2, str, BnrUtils.SCLOUD_SOURCE, false, t.f.f22691z, 8) : i0.a(i0Var, DisplayType.COVER, str, BnrUtils.SCLOUD_SOURCE, false, j0.f15011h, 8), displayType == DisplayType.COVER);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15031h;
    }
}
