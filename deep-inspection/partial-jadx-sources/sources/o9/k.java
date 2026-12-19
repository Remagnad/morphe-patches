package o9;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f18678a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f18679b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Uri f18680c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Uri f18681d;

    @Inject
    public k(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f18678a = context;
        this.f18679b = "InitializableProvider";
        this.f18680c = Uri.parse("content://com.samsung.android.settings.intelligence.search.devicesearch.DeviceSearchIndexProvider");
        this.f18681d = Uri.parse("content://com.samsung.android.scs.ai.search/v1");
    }

    public final void a(ContentResolver contentResolver, ArrayList arrayList) {
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new j(contentResolver, (i) it.next(), this, null), 3, null);
        }
    }
}
