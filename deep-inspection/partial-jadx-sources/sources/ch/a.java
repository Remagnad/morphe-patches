package ch;

import android.content.Context;
import android.content.res.XmlResourceParser;
import android.support.v4.media.e;
import bh.h;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.samsung.android.scloud.oem.lib.ClientProvider;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4605a;

    private static void b(XmlResourceParser xmlResourceParser) {
        try {
            String attributeValue = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
            String attributeValue2 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
            try {
                HashMap map = ClientProvider.f7653h;
                c.a("ClientProvider", "register - xml5 : " + attributeValue + ", v :" + attributeValue2);
                e.w(Class.forName(attributeValue2).newInstance());
                ClientProvider.f7655j.put(attributeValue, new kh.b());
            } catch (ClassCastException e3) {
                HashMap map2 = ClientProvider.f7653h;
                c.b("ClientProvider", "failed cast to SyncClient ", e3);
            }
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e10) {
            e10.printStackTrace();
        }
    }

    private static void c(XmlResourceParser xmlResourceParser) {
        try {
            String attributeValue = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
            String attributeValue2 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
            try {
                HashMap map = ClientProvider.f7653h;
                c.a("ClientProvider", "register - xml5 : " + attributeValue + ", v :" + attributeValue2);
                e.w(Class.forName(attributeValue2).newInstance());
                jh.b bVar = new jh.b();
                ClientProvider.f7655j.put("sync_" + attributeValue, bVar);
            } catch (ClassCastException e3) {
                HashMap map2 = ClientProvider.f7653h;
                c.b("ClientProvider", "failed cast to SyncClient ", e3);
            }
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e10) {
            e10.printStackTrace();
        }
    }

    private static void d(XmlResourceParser xmlResourceParser) {
        try {
            String attributeValue = xmlResourceParser.getAttributeValue(null, SALogging.Constants.Detail.KEY_TYPE);
            String attributeValue2 = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
            String attributeValue3 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
            if ("sync".equals(attributeValue)) {
                HashMap map = ClientProvider.f7653h;
                c.c("ClientProvider", "register - xml5 : " + attributeValue + ", " + attributeValue2 + ", " + attributeValue3);
                try {
                    e.w(Class.forName(attributeValue3).newInstance());
                    ClientProvider.f7655j.put(attributeValue2, new h());
                } catch (ClassCastException e3) {
                    HashMap map2 = ClientProvider.f7653h;
                    c.b("ClientProvider", "failed cast SyncClientManager class to IRecordDataClient~!! ", e3);
                }
            } else {
                HashMap map3 = ClientProvider.f7653h;
                c.c("ClientProvider", "register - xml5 : " + attributeValue + ", " + attributeValue2 + ", " + attributeValue3);
                try {
                    e.w(Class.forName(attributeValue3).newInstance());
                    bh.c cVar = new bh.c();
                    ClientProvider.f7655j.put("multi_" + attributeValue2, cVar);
                } catch (ClassCastException e10) {
                    HashMap map4 = ClientProvider.f7653h;
                    c.b("ClientProvider", "failed cast BackupClientManager class to IRecordDataClient~!! ", e10);
                }
            }
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e11) {
            e11.printStackTrace();
        }
    }

    /* JADX INFO: Removed unreachable split cross block B:61:0x0207 */
    public final void a(Context context, XmlResourceParser xmlResourceParser) {
        switch (this.f4605a) {
            case 0:
                try {
                    String attributeValue = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
                    String attributeValue2 = xmlResourceParser.getAttributeValue(null, "contents_id");
                    String attributeValue3 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
                    String attributeValue4 = xmlResourceParser.getAttributeValue(null, "category");
                    HashMap map = ClientProvider.f7653h;
                    c.a("ClientProvider", "register - xml5 : " + attributeValue + ", " + attributeValue2 + ", " + attributeValue3 + ", " + attributeValue4);
                    try {
                        if (ParserConstants.VALUE_TRUE.equals(xmlResourceParser.getAttributeValue(null, "quick_backup"))) {
                            c.c("ClientProvider", "register - xml6 quick_backup : " + attributeValue + ", " + attributeValue2 + ", " + attributeValue3);
                            ClientProvider.f7655j.put(attributeValue, new ih.e((ih.b) Class.forName(attributeValue3).newInstance()));
                        } else {
                            c.c("ClientProvider", "register - xml6 : " + attributeValue + ", " + attributeValue2 + ", " + attributeValue3);
                            e.w(Class.forName(attributeValue3).newInstance());
                            ClientProvider.f7655j.put(attributeValue, new gh.b());
                        }
                    } catch (ClassCastException e3) {
                        HashMap map2 = ClientProvider.f7653h;
                        c.b("ClientProvider", "failed cast to BNRClient~!! ", e3);
                    }
                } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e10) {
                    e10.printStackTrace();
                    return;
                }
                break;
            case 1:
                try {
                    String attributeValue5 = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
                    String attributeValue6 = xmlResourceParser.getAttributeValue(null, "contents_id");
                    String attributeValue7 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
                    String attributeValue8 = xmlResourceParser.getAttributeValue(null, "category");
                    HashMap map3 = ClientProvider.f7653h;
                    c.a("ClientProvider", "register - xml5 : " + attributeValue5 + ", " + attributeValue6 + ", " + attributeValue7 + ", " + attributeValue8);
                    try {
                        c.c("ClientProvider", "register - xml6 quick_backup : " + attributeValue5 + ", " + attributeValue6 + ", " + attributeValue7);
                        ClientProvider.f7655j.put(attributeValue5, new ih.e((ih.b) Class.forName(attributeValue7).newInstance()));
                    } catch (ClassCastException e11) {
                        HashMap map4 = ClientProvider.f7653h;
                        c.b("ClientProvider", "failed cast to BNRClient~!! ", e11);
                    }
                } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e12) {
                    e12.printStackTrace();
                    return;
                }
                break;
            case 2:
                try {
                    String attributeValue9 = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
                    String attributeValue10 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
                    String attributeValue11 = xmlResourceParser.getAttributeValue(null, "client_data_directory");
                    HashMap map5 = ClientProvider.f7653h;
                    c.c("ClientProvider", "register - xml5 : " + attributeValue9 + ", " + attributeValue10 + ", clientDataDirectory : " + attributeValue11);
                    try {
                        e.w(Class.forName(attributeValue10).newInstance());
                        fh.b bVar = new fh.b();
                        bVar.f11233d = attributeValue11;
                        ClientProvider.f7655j.put("record_" + attributeValue9, bVar);
                    } catch (ClassCastException e13) {
                        HashMap map6 = ClientProvider.f7653h;
                        c.b("ClientProvider", "failed cast to BNRClient~!! ", e13);
                    }
                } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e14) {
                    e14.printStackTrace();
                    return;
                }
                break;
            case 3:
                try {
                    String attributeValue12 = xmlResourceParser.getAttributeValue(null, FlagManager.EXTRA_NAME);
                    String attributeValue13 = xmlResourceParser.getAttributeValue(null, "client_impl_class");
                    HashMap map7 = ClientProvider.f7653h;
                    c.c("ClientProvider", "register - xml5 : " + attributeValue12 + ", " + attributeValue13);
                    try {
                        c.c("ClientProvider", "register - xml7 has_file : " + attributeValue12 + ", " + attributeValue13);
                        e.w(Class.forName(attributeValue13).newInstance());
                        eh.c cVar = new eh.c();
                        ClientProvider.f7655j.put("file_" + attributeValue12, cVar);
                    } catch (ClassCastException e15) {
                        HashMap map8 = ClientProvider.f7653h;
                        c.b("ClientProvider", "failed cast to BNRClient~!! ", e15);
                    }
                } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e16) {
                    e16.printStackTrace();
                    return;
                }
                break;
            case 4:
                b(xmlResourceParser);
                break;
            case 5:
                c(xmlResourceParser);
                break;
            default:
                d(xmlResourceParser);
                break;
        }
    }
}
