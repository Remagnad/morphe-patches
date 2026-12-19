package com.samsung.app.honeyspace.edge.backup;

import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.SALogging;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.Attributes;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends DefaultHandler {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Boolean f7832e = Boolean.FALSE;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f7833h = "";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c f7834i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f7835j = new ArrayList();

    public d(File file) throws SAXException {
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        sAXParserFactoryNewInstance.setNamespaceAware(true);
        XMLReader xMLReader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
        xMLReader.setContentHandler(this);
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                xMLReader.parse(new InputSource(new InputStreamReader(fileInputStream, StandardCharsets.UTF_8)));
                fileInputStream.close();
            } catch (Throwable th2) {
                try {
                    fileInputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (IOException e3) {
            Log.e("Edge.CocktailBarXmlParser", e3.toString());
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void characters(char[] cArr, int i6, int i10) {
        if (this.f7832e.booleanValue()) {
            this.f7833h += new String(cArr, i6, i10);
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void endElement(String str, String str2, String str3) {
        this.f7832e = Boolean.FALSE;
        if (str2.equalsIgnoreCase("value")) {
            this.f7834i.f7830b = this.f7833h;
        } else if (str2.equalsIgnoreCase(SALogging.Constants.Detail.KEY_TYPE)) {
            this.f7834i.f7831c = this.f7833h;
        }
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public final void startElement(String str, String str2, String str3, Attributes attributes) {
        this.f7832e = Boolean.TRUE;
        this.f7833h = "";
        if (str2.equalsIgnoreCase("setting")) {
            c cVar = new c();
            this.f7834i = cVar;
            cVar.f7829a = attributes.getValue(FlagManager.EXTRA_NAME);
            this.f7835j.add(this.f7834i);
        }
    }
}
