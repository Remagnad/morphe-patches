package xf;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.preference.BasePreferenceDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends BasePreferenceDataSource implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f25644e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public d(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        super(context, "com.sec.android.app.launcher.prefs", coroutineScope, HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        this.f25644e = "OneUiPreferenceDataSourceImpl";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25644e;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x01de  */
    /* JADX WARN: Code duplicated, block: B:42:0x023e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:43:0x023f  */
    /* JADX WARN: Code duplicated, block: B:47:0x025c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x0246 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x0199 -> B:33:0x019d). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:43:0x023f -> B:44:0x0241). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public final java.lang.Object migrate(kotlin.coroutines.Continuation r25) {
        /*
            Method dump skipped, instruction units count: 608
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: xf.d.migrate(kotlin.coroutines.Continuation):java.lang.Object");
    }
}
