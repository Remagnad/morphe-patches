package ca;

import android.view.ContextThemeWrapper;
import androidx.preference.PreferenceCategory;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public mm.n f4298e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f4299h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CategoryPreferenceFragment f4300i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ContextThemeWrapper f4301j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f4302k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PreferenceCategory f4303l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f4304m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f4305n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ CategoryPreferenceFragment f4306o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f4307p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ List f4308q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ ContextThemeWrapper f4309r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(CategoryPreferenceFragment categoryPreferenceFragment, kotlin.jvm.internal.z zVar, List list, ContextThemeWrapper contextThemeWrapper, Continuation continuation) {
        super(2, continuation);
        this.f4306o = categoryPreferenceFragment;
        this.f4307p = zVar;
        this.f4308q = list;
        this.f4309r = contextThemeWrapper;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f4306o, this.f4307p, this.f4308q, this.f4309r, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0087  */
    /* JADX WARN: Code duplicated, block: B:20:0x00a7 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x00a5 -> B:21:0x00a8). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r18) {
        /*
            Method dump skipped, instruction units count: 349
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ca.e.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
