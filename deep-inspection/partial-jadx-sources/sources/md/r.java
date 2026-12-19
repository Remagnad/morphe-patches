package md;

import android.content.Context;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends l {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final p f17827k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f17828l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f17829m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f17830n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(Context context, v vVar) {
        super(context, vVar);
        gi.k.m(context, "context");
        gi.k.m(vVar, "itemMaker");
        this.f17828l = new ArrayList();
        this.f17830n = "SuggestedAppsProvider[PresetItems]";
        this.f17827k = new p(context, new n8.b(6, this));
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:48:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:49:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:59:0x0144 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:60:0x0145  */
    /* JADX WARN: Code duplicated, block: B:69:0x010a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x00e4 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Path cross not found for [B:19:0x006a, B:30:0x007a], limit reached: 59 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:60:0x0145 -> B:61:0x014c). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // md.l
    public final java.lang.Object a(java.util.Set r12, java.util.Set r13, java.util.Set r14, kotlin.coroutines.Continuation r15) {
        /*
            Method dump skipped, instruction units count: 348
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: md.r.a(java.util.Set, java.util.Set, java.util.Set, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17830n;
    }
}
