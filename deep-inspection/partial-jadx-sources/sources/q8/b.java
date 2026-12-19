package q8;

import android.os.UserManager;
import com.honeyspace.common.constants.HoneySpaceConstants;

/* JADX INFO: loaded from: classes.dex */
public final class b extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20799e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f20800h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(c cVar, int i6) {
        super(0);
        this.f20799e = i6;
        this.f20800h = cVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f20799e;
        c cVar = this.f20800h;
        switch (i6) {
            case 0:
                return cVar.f20801e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
            default:
                return (UserManager) cVar.f20801e.getSystemService(UserManager.class);
        }
    }
}
