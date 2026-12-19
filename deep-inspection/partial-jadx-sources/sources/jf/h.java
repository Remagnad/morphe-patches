package jf;

import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f15545e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public q f15546h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public DisplayType f15547i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ItemGroupData f15548j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HoneyState f15549k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f15550l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f15551m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f15552n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f15553o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ ItemGroupData f15554p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ q f15555q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ CoroutineContext f15556r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ DisplayType f15557s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ boolean f15558t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ HoneyState f15559u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(HoneyState honeyState, ItemGroupData itemGroupData, DisplayType displayType, q qVar, Continuation continuation, CoroutineContext coroutineContext, boolean z2) {
        super(2, continuation);
        this.f15554p = itemGroupData;
        this.f15555q = qVar;
        this.f15556r = coroutineContext;
        this.f15557s = displayType;
        this.f15558t = z2;
        this.f15559u = honeyState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        ItemGroupData itemGroupData = this.f15554p;
        q qVar = this.f15555q;
        CoroutineContext coroutineContext = this.f15556r;
        return new h(this.f15559u, itemGroupData, this.f15557s, qVar, continuation, coroutineContext, this.f15558t);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00d2 A[Catch: all -> 0x0176, TryCatch #1 {all -> 0x0176, all -> 0x01f4, blocks: (B:8:0x002b, B:20:0x00cc, B:22:0x00d2, B:24:0x00e1, B:25:0x00f2, B:26:0x0102, B:70:0x0251, B:28:0x0110, B:32:0x0123, B:33:0x0138, B:40:0x0179, B:43:0x018d, B:54:0x01e8, B:58:0x01f9, B:64:0x0216, B:56:0x01f5, B:57:0x01f8, B:16:0x0063, B:19:0x0070, B:46:0x01aa, B:50:0x01b6, B:13:0x0048), top: B:79:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x00e1 A[Catch: all -> 0x0176, TryCatch #1 {all -> 0x0176, all -> 0x01f4, blocks: (B:8:0x002b, B:20:0x00cc, B:22:0x00d2, B:24:0x00e1, B:25:0x00f2, B:26:0x0102, B:70:0x0251, B:28:0x0110, B:32:0x0123, B:33:0x0138, B:40:0x0179, B:43:0x018d, B:54:0x01e8, B:58:0x01f9, B:64:0x0216, B:56:0x01f5, B:57:0x01f8, B:16:0x0063, B:19:0x0070, B:46:0x01aa, B:50:0x01b6, B:13:0x0048), top: B:79:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x00f2 A[Catch: all -> 0x0176, TryCatch #1 {all -> 0x0176, all -> 0x01f4, blocks: (B:8:0x002b, B:20:0x00cc, B:22:0x00d2, B:24:0x00e1, B:25:0x00f2, B:26:0x0102, B:70:0x0251, B:28:0x0110, B:32:0x0123, B:33:0x0138, B:40:0x0179, B:43:0x018d, B:54:0x01e8, B:58:0x01f9, B:64:0x0216, B:56:0x01f5, B:57:0x01f8, B:16:0x0063, B:19:0x0070, B:46:0x01aa, B:50:0x01b6, B:13:0x0048), top: B:79:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x0207  */
    /* JADX WARN: Code duplicated, block: B:62:0x0211  */
    /* JADX WARN: Code duplicated, block: B:63:0x0214  */
    /* JADX WARN: Code duplicated, block: B:66:0x0238 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:67:0x0239  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:36:0x0163 -> B:37:0x016e). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:71:0x0277 -> B:72:0x027d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r24) {
        /*
            Method dump skipped, instruction units count: 670
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.h.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
