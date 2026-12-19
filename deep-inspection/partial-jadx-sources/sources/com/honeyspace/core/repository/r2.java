package com.honeyspace.core.repository;

import android.util.Xml;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.SpaceDataExtractor;
import com.honeyspace.sdk.database.entity.ItemData;
import java.io.IOException;
import java.io.StringWriter;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes.dex */
public final class r2 implements SpaceDataExtractor, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySpaceInfo f6100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SpaceDB f6101h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f6102i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineDispatcher f6103j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f6104k;

    @Inject
    public r2(HoneySpaceInfo honeySpaceInfo, SpaceDB spaceDB, HoneyDataSource honeyDataSource, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(spaceDB, "spaceDB");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        this.f6100e = honeySpaceInfo;
        this.f6101h = spaceDB;
        this.f6102i = honeyDataSource;
        this.f6103j = coroutineDispatcher;
        this.f6104k = "SpaceDataExtractor";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.sdk.database.SpaceDataExtractor
    public final Object extract(String str, Continuation continuation) throws IOException {
        p2 p2Var;
        if (continuation instanceof p2) {
            p2Var = (p2) continuation;
            int i6 = p2Var.f6064j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                p2Var.f6064j = i6 - Integer.MIN_VALUE;
            } else {
                p2Var = new p2(this, continuation);
            }
        } else {
            p2Var = new p2(this, continuation);
        }
        Object objWithContext = p2Var.f6062h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = p2Var.f6064j;
        if (i10 == 0) {
            uh.a.l0(objWithContext);
            if (!gi.k.d(this.f6100e.getName(), str)) {
                p2Var.f6061e = this;
                p2Var.f6064j = 1;
                objWithContext = BuildersKt.withContext(this.f6103j, new q2(this, null), p2Var);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        this = p2Var.f6061e;
        uh.a.l0(objWithContext);
        if (!((Boolean) objWithContext).booleanValue()) {
            StringWriter stringWriter = new StringWriter();
            XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
            xmlSerializerNewSerializer.setOutput(stringWriter);
            xmlSerializerNewSerializer.startDocument("UTF-8", Boxing.boxBoolean(true));
            this.getClass();
            xmlSerializerNewSerializer.text(ParserConstants.NEW_LINE);
            xmlSerializerNewSerializer.startTag(null, ParserConstants.TAG_HIDDEN_COMPONENTS);
            for (ItemData itemData : this.f6102i.getHiddenAppList()) {
                LogTagBuildersKt.info(this, "extract hidden item " + itemData);
                xmlSerializerNewSerializer.text(ParserConstants.NEW_LINE);
                xmlSerializerNewSerializer.startTag(null, ParserConstants.TAG_ITEM);
                xmlSerializerNewSerializer.attribute(null, "component", itemData.getComponent());
                xmlSerializerNewSerializer.attribute(null, ParserConstants.ATTR_PROFILE_ID, String.valueOf(itemData.getProfileId()));
                xmlSerializerNewSerializer.attribute(null, ParserConstants.ATTR_HIDDEN, String.valueOf(itemData.getHidden().getValue()));
                xmlSerializerNewSerializer.endTag(null, ParserConstants.TAG_ITEM);
            }
            xmlSerializerNewSerializer.endTag(null, ParserConstants.TAG_HIDDEN_COMPONENTS);
            xmlSerializerNewSerializer.endDocument();
            xmlSerializerNewSerializer.flush();
            String string = stringWriter.toString();
            gi.k.l(string, "writer.toString()");
            Charset charset = StandardCharsets.UTF_8;
            gi.k.l(charset, "UTF_8");
            byte[] bytes = string.getBytes(charset);
            gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
            return bytes;
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6104k;
    }
}
