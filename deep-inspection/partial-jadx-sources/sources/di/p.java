package di;

import android.util.Xml;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f8944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f8945h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f8946i;

    public p(ArrayList arrayList) {
        gi.k.m(arrayList, "appsEdgeSettingList");
        this.f8944e = arrayList;
        this.f8945h = LoggingConstants.DND_REQUEST_FROM_APPS_EDGE;
        this.f8946i = "AppsEdge.GenerateXML";
    }

    public final File a(String str) {
        gi.k.m(str, BnrUtils.FILE_PATH);
        LogTagBuildersKt.info(this, "strPath: ".concat(str));
        File file = new File(str);
        if (!file.exists()) {
            LogTagBuildersKt.info(this, file.mkdir() + "folder created last");
        }
        File file2 = new File(com.honeyspace.ui.common.parser.a.j(file.getPath(), "/appsedge.xml"));
        if ((!file2.exists() || file2.delete()) && file2.createNewFile()) {
            XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
            FileWriter fileWriter = new FileWriter(file2);
            xmlSerializerNewSerializer.setOutput(fileWriter);
            xmlSerializerNewSerializer.startDocument("UTF-8", Boolean.TRUE);
            String str2 = this.f8945h;
            xmlSerializerNewSerializer.startTag("", str2);
            for (h hVar : this.f8944e) {
                xmlSerializerNewSerializer.startTag("", "app");
                xmlSerializerNewSerializer.attribute("", FlagManager.EXTRA_NAME, hVar.f8896b);
                xmlSerializerNewSerializer.startTag("", SALogging.Constants.Detail.KEY_TYPE);
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8897c));
                xmlSerializerNewSerializer.endTag("", SALogging.Constants.Detail.KEY_TYPE);
                xmlSerializerNewSerializer.startTag("", "pos");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8898d));
                xmlSerializerNewSerializer.endTag("", "pos");
                xmlSerializerNewSerializer.startTag("", "id");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8895a));
                xmlSerializerNewSerializer.endTag("", "id");
                xmlSerializerNewSerializer.startTag("", "app_info_array");
                xmlSerializerNewSerializer.text(hVar.f8901g);
                xmlSerializerNewSerializer.endTag("", "app_info_array");
                xmlSerializerNewSerializer.startTag("", "color_index");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8904j));
                xmlSerializerNewSerializer.endTag("", "color_index");
                xmlSerializerNewSerializer.startTag("", "custom_color");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8905k));
                xmlSerializerNewSerializer.endTag("", "custom_color");
                xmlSerializerNewSerializer.startTag("", "container_id");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8902h));
                xmlSerializerNewSerializer.endTag("", "container_id");
                xmlSerializerNewSerializer.startTag("", "intent");
                xmlSerializerNewSerializer.text(hVar.f8903i);
                xmlSerializerNewSerializer.endTag("", "intent");
                xmlSerializerNewSerializer.startTag("", "component_name");
                xmlSerializerNewSerializer.text(hVar.f8899e);
                xmlSerializerNewSerializer.endTag("", "component_name");
                xmlSerializerNewSerializer.startTag("", "user_id");
                xmlSerializerNewSerializer.text(String.valueOf(hVar.f8900f));
                xmlSerializerNewSerializer.endTag("", "user_id");
                xmlSerializerNewSerializer.endTag("", "app");
            }
            xmlSerializerNewSerializer.endTag("", str2);
            xmlSerializerNewSerializer.endDocument();
            try {
                fileWriter.flush();
                fileWriter.close();
                return file2;
            } catch (IOException e3) {
                LogTagBuildersKt.errorInfo(this, "generateResultXML exception " + e3);
                return file2;
            }
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8946i;
    }
}
