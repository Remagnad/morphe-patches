package vf;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.preference.BasePreferenceDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends BasePreferenceDataSource implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24540e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public d(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        super(context, "com.sec.android.app.launcher.easy.prefs", coroutineScope, HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        this.f24540e = "EasyPreferenceDataSourceImpl";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24540e;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0085  */
    /* JADX WARN: Code duplicated, block: B:19:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:20:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:23:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:27:0x0100 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x0101  */
    /* JADX WARN: Code duplicated, block: B:32:0x0109 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x00af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x0101 -> B:29:0x0103). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:28:0x0101
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public final java.lang.Object migrate(kotlin.coroutines.Continuation r21) {
        /*
            Method dump skipped, instruction units count: 271
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: vf.d.migrate(kotlin.coroutines.Continuation):java.lang.Object");
    }
}
