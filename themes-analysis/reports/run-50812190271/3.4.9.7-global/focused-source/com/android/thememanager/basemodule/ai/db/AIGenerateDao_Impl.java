package com.android.thememanager.basemodule.ai.db;

import androidx.annotation.o0;
import androidx.room.q1;
import androidx.room.util.r;
import androidx.room.x;
import androidx.room.z;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miwallpaper.q;
import com.theme.pet.maml.AiPetProvider;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import kotlin.jvm.functions.Function1;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public final class AIGenerateDao_Impl implements AIGenerateDao {
    private final q1 __db;
    private final z<AIWallpaperBean> __insertAdapterOfAIWallpaperBean = new z<AIWallpaperBean>() { // from class: com.android.thememanager.basemodule.ai.db.AIGenerateDao_Impl.1
        @Override // androidx.room.z
        @o0
        protected String createQuery() {
            MethodRecorder.i(4602);
            MethodRecorder.o(4602);
            return "INSERT OR ABORT INTO `AIGenerateTable` (`local_identify`,`biz_id`,`cover_pic_path`,`video_path`,`task_id`,`aes_key`,`state`,`state_extra_info`,`create_time`,`update_time`,`source_type`,`preview_Path`,`download_path`,`pre_fds_signature_url`,`delete_status`,`video_info_extra`,`task_status`,`build_rearscreen`,`mtz_url`,`mtz_local_url`,`generated_content_type`,`style_id`,`style_pic_down_path`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // androidx.room.z
        public void bind(@o0 final i2.f statement, final AIWallpaperBean entity) {
            MethodRecorder.i(4603);
            String str = entity.localIdentify;
            if (str == null) {
                statement.f(1);
            } else {
                statement.T0(1, str);
            }
            String str2 = entity.bizId;
            if (str2 == null) {
                statement.f(2);
            } else {
                statement.T0(2, str2);
            }
            String str3 = entity.coverPicPath;
            if (str3 == null) {
                statement.f(3);
            } else {
                statement.T0(3, str3);
            }
            String str4 = entity.videoPath;
            if (str4 == null) {
                statement.f(4);
            } else {
                statement.T0(4, str4);
            }
            String str5 = entity.taskId;
            if (str5 == null) {
                statement.f(5);
            } else {
                statement.T0(5, str5);
            }
            String str6 = entity.aesKey;
            if (str6 == null) {
                statement.f(6);
            } else {
                statement.T0(6, str6);
            }
            String str7 = entity.state;
            if (str7 == null) {
                statement.f(7);
            } else {
                statement.T0(7, str7);
            }
            String str8 = entity.stateExtraInfo;
            if (str8 == null) {
                statement.f(8);
            } else {
                statement.T0(8, str8);
            }
            statement.d(9, entity.createTime);
            statement.d(10, entity.updateTime);
            statement.d(11, entity.sourceType);
            String str9 = entity.videoPreviewPath;
            if (str9 == null) {
                statement.f(12);
            } else {
                statement.T0(12, str9);
            }
            String str10 = entity.videoDownloadPath;
            if (str10 == null) {
                statement.f(13);
            } else {
                statement.T0(13, str10);
            }
            String str11 = entity.preFdsSignatureUrl;
            if (str11 == null) {
                statement.f(14);
            } else {
                statement.T0(14, str11);
            }
            statement.d(15, entity.deleteStatus);
            String str12 = entity.videoInfoExtra;
            if (str12 == null) {
                statement.f(16);
            } else {
                statement.T0(16, str12);
            }
            statement.d(17, entity.taskStatus);
            statement.d(18, entity.buildRearScreen);
            String str13 = entity.mtzUrl;
            if (str13 == null) {
                statement.f(19);
            } else {
                statement.T0(19, str13);
            }
            String str14 = entity.mtzLocalUrl;
            if (str14 == null) {
                statement.f(20);
            } else {
                statement.T0(20, str14);
            }
            statement.d(21, entity.generatedContentType);
            String str15 = entity.styleId;
            if (str15 == null) {
                statement.f(22);
            } else {
                statement.T0(22, str15);
            }
            String str16 = entity.stylePicDownloadPath;
            if (str16 == null) {
                statement.f(23);
            } else {
                statement.T0(23, str16);
            }
            MethodRecorder.o(4603);
        }
    };
    private final x<AIWallpaperBean> __deleteAdapterOfAIWallpaperBean = new x<AIWallpaperBean>() { // from class: com.android.thememanager.basemodule.ai.db.AIGenerateDao_Impl.2
        @Override // androidx.room.x
        @o0
        protected String createQuery() {
            MethodRecorder.i(4600);
            MethodRecorder.o(4600);
            return "DELETE FROM `AIGenerateTable` WHERE `local_identify` = ?";
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // androidx.room.x
        public void bind(@o0 final i2.f statement, final AIWallpaperBean entity) {
            MethodRecorder.i(4601);
            String str = entity.localIdentify;
            if (str == null) {
                statement.f(1);
            } else {
                statement.T0(1, str);
            }
            MethodRecorder.o(4601);
        }
    };
    private final x<AIWallpaperBean> __updateAdapterOfAIWallpaperBean = new x<AIWallpaperBean>() { // from class: com.android.thememanager.basemodule.ai.db.AIGenerateDao_Impl.3
        @Override // androidx.room.x
        @o0
        protected String createQuery() {
            MethodRecorder.i(4598);
            MethodRecorder.o(4598);
            return "UPDATE OR ABORT `AIGenerateTable` SET `local_identify` = ?,`biz_id` = ?,`cover_pic_path` = ?,`video_path` = ?,`task_id` = ?,`aes_key` = ?,`state` = ?,`state_extra_info` = ?,`create_time` = ?,`update_time` = ?,`source_type` = ?,`preview_Path` = ?,`download_path` = ?,`pre_fds_signature_url` = ?,`delete_status` = ?,`video_info_extra` = ?,`task_status` = ?,`build_rearscreen` = ?,`mtz_url` = ?,`mtz_local_url` = ?,`generated_content_type` = ?,`style_id` = ?,`style_pic_down_path` = ? WHERE `local_identify` = ?";
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // androidx.room.x
        public void bind(@o0 final i2.f statement, final AIWallpaperBean entity) {
            MethodRecorder.i(4599);
            String str = entity.localIdentify;
            if (str == null) {
                statement.f(1);
            } else {
                statement.T0(1, str);
            }
            String str2 = entity.bizId;
            if (str2 == null) {
                statement.f(2);
            } else {
                statement.T0(2, str2);
            }
            String str3 = entity.coverPicPath;
            if (str3 == null) {
                statement.f(3);
            } else {
                statement.T0(3, str3);
            }
            String str4 = entity.videoPath;
            if (str4 == null) {
                statement.f(4);
            } else {
                statement.T0(4, str4);
            }
            String str5 = entity.taskId;
            if (str5 == null) {
                statement.f(5);
            } else {
                statement.T0(5, str5);
            }
            String str6 = entity.aesKey;
            if (str6 == null) {
                statement.f(6);
            } else {
                statement.T0(6, str6);
            }
            String str7 = entity.state;
            if (str7 == null) {
                statement.f(7);
            } else {
                statement.T0(7, str7);
            }
            String str8 = entity.stateExtraInfo;
            if (str8 == null) {
                statement.f(8);
            } else {
                statement.T0(8, str8);
            }
            statement.d(9, entity.createTime);
            statement.d(10, entity.updateTime);
            statement.d(11, entity.sourceType);
            String str9 = entity.videoPreviewPath;
            if (str9 == null) {
                statement.f(12);
            } else {
                statement.T0(12, str9);
            }
            String str10 = entity.videoDownloadPath;
            if (str10 == null) {
                statement.f(13);
            } else {
                statement.T0(13, str10);
            }
            String str11 = entity.preFdsSignatureUrl;
            if (str11 == null) {
                statement.f(14);
            } else {
                statement.T0(14, str11);
            }
            statement.d(15, entity.deleteStatus);
            String str12 = entity.videoInfoExtra;
            if (str12 == null) {
                statement.f(16);
            } else {
                statement.T0(16, str12);
            }
            statement.d(17, entity.taskStatus);
            statement.d(18, entity.buildRearScreen);
            String str13 = entity.mtzUrl;
            if (str13 == null) {
                statement.f(19);
            } else {
                statement.T0(19, str13);
            }
            String str14 = entity.mtzLocalUrl;
            if (str14 == null) {
                statement.f(20);
            } else {
                statement.T0(20, str14);
            }
            statement.d(21, entity.generatedContentType);
            String str15 = entity.styleId;
            if (str15 == null) {
                statement.f(22);
            } else {
                statement.T0(22, str15);
            }
            String str16 = entity.stylePicDownloadPath;
            if (str16 == null) {
                statement.f(23);
            } else {
                statement.T0(23, str16);
            }
            String str17 = entity.localIdentify;
            if (str17 == null) {
                statement.f(24);
            } else {
                statement.T0(24, str17);
            }
            MethodRecorder.o(4599);
        }
    };

    public AIGenerateDao_Impl(@o0 final q1 __db) {
        this.__db = __db;
    }

    public static /* synthetic */ List b(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("SELECT * FROM AIGenerateTable ORDER BY create_time DESC");
        try {
            int iD = r.d(fVarK0, AiPetProvider.f145503f);
            int iD2 = r.d(fVarK0, "biz_id");
            int iD3 = r.d(fVarK0, "cover_pic_path");
            int iD4 = r.d(fVarK0, q.L0);
            int iD5 = r.d(fVarK0, "task_id");
            int iD6 = r.d(fVarK0, "aes_key");
            int iD7 = r.d(fVarK0, "state");
            int iD8 = r.d(fVarK0, "state_extra_info");
            int iD9 = r.d(fVarK0, "create_time");
            int iD10 = r.d(fVarK0, "update_time");
            int iD11 = r.d(fVarK0, "source_type");
            int iD12 = r.d(fVarK0, "preview_Path");
            int iD13 = r.d(fVarK0, "download_path");
            int iD14 = r.d(fVarK0, "pre_fds_signature_url");
            int iD15 = r.d(fVarK0, "delete_status");
            int iD16 = r.d(fVarK0, "video_info_extra");
            int iD17 = r.d(fVarK0, com.android.thememanager.basemodule.analysis.i.f58345n9);
            int iD18 = r.d(fVarK0, "build_rearscreen");
            int iD19 = r.d(fVarK0, "mtz_url");
            int iD20 = r.d(fVarK0, "mtz_local_url");
            int iD21 = r.d(fVarK0, "generated_content_type");
            int iD22 = r.d(fVarK0, "style_id");
            int iD23 = r.d(fVarK0, "style_pic_down_path");
            ArrayList arrayList = new ArrayList();
            while (fVarK0.I0()) {
                ArrayList arrayList2 = arrayList;
                int i10 = iD;
                AIWallpaperBean aIWallpaperBean = new AIWallpaperBean(fVarK0.isNull(iD) ? null : fVarK0.P1(iD));
                if (fVarK0.isNull(iD2)) {
                    aIWallpaperBean.bizId = null;
                } else {
                    aIWallpaperBean.bizId = fVarK0.P1(iD2);
                }
                if (fVarK0.isNull(iD3)) {
                    aIWallpaperBean.coverPicPath = null;
                } else {
                    aIWallpaperBean.coverPicPath = fVarK0.P1(iD3);
                }
                if (fVarK0.isNull(iD4)) {
                    aIWallpaperBean.videoPath = null;
                } else {
                    aIWallpaperBean.videoPath = fVarK0.P1(iD4);
                }
                if (fVarK0.isNull(iD5)) {
                    aIWallpaperBean.taskId = null;
                } else {
                    aIWallpaperBean.taskId = fVarK0.P1(iD5);
                }
                if (fVarK0.isNull(iD6)) {
                    aIWallpaperBean.aesKey = null;
                } else {
                    aIWallpaperBean.aesKey = fVarK0.P1(iD6);
                }
                if (fVarK0.isNull(iD7)) {
                    aIWallpaperBean.state = null;
                } else {
                    aIWallpaperBean.state = fVarK0.P1(iD7);
                }
                if (fVarK0.isNull(iD8)) {
                    aIWallpaperBean.stateExtraInfo = null;
                } else {
                    aIWallpaperBean.stateExtraInfo = fVarK0.P1(iD8);
                }
                int i11 = iD2;
                int i12 = iD3;
                aIWallpaperBean.createTime = fVarK0.getLong(iD9);
                aIWallpaperBean.updateTime = fVarK0.getLong(iD10);
                aIWallpaperBean.sourceType = (int) fVarK0.getLong(iD11);
                if (fVarK0.isNull(iD12)) {
                    aIWallpaperBean.videoPreviewPath = null;
                } else {
                    aIWallpaperBean.videoPreviewPath = fVarK0.P1(iD12);
                }
                if (fVarK0.isNull(iD13)) {
                    aIWallpaperBean.videoDownloadPath = null;
                } else {
                    aIWallpaperBean.videoDownloadPath = fVarK0.P1(iD13);
                }
                if (fVarK0.isNull(iD14)) {
                    aIWallpaperBean.preFdsSignatureUrl = null;
                } else {
                    aIWallpaperBean.preFdsSignatureUrl = fVarK0.P1(iD14);
                }
                int i13 = iD15;
                int i14 = iD4;
                aIWallpaperBean.deleteStatus = (int) fVarK0.getLong(i13);
                int i15 = iD16;
                if (fVarK0.isNull(i15)) {
                    aIWallpaperBean.videoInfoExtra = null;
                } else {
                    aIWallpaperBean.videoInfoExtra = fVarK0.P1(i15);
                }
                int i16 = iD17;
                aIWallpaperBean.taskStatus = (int) fVarK0.getLong(i16);
                int i17 = iD18;
                aIWallpaperBean.buildRearScreen = (int) fVarK0.getLong(i17);
                int i18 = iD19;
                if (fVarK0.isNull(i18)) {
                    aIWallpaperBean.mtzUrl = null;
                } else {
                    aIWallpaperBean.mtzUrl = fVarK0.P1(i18);
                }
                int i19 = iD20;
                if (fVarK0.isNull(i19)) {
                    aIWallpaperBean.mtzLocalUrl = null;
                } else {
                    aIWallpaperBean.mtzLocalUrl = fVarK0.P1(i19);
                }
                int i20 = iD21;
                aIWallpaperBean.generatedContentType = (int) fVarK0.getLong(i20);
                int i21 = iD22;
                if (fVarK0.isNull(i21)) {
                    aIWallpaperBean.styleId = null;
                } else {
                    aIWallpaperBean.styleId = fVarK0.P1(i21);
                }
                int i22 = iD23;
                if (fVarK0.isNull(i22)) {
                    aIWallpaperBean.stylePicDownloadPath = null;
                } else {
                    aIWallpaperBean.stylePicDownloadPath = fVarK0.P1(i22);
                }
                arrayList2.add(aIWallpaperBean);
                arrayList = arrayList2;
                iD2 = i11;
                iD23 = i22;
                iD = i10;
                iD4 = i14;
                iD15 = i13;
                iD16 = i15;
                iD17 = i16;
                iD18 = i17;
                iD19 = i18;
                iD20 = i19;
                iD21 = i20;
                iD22 = i21;
                iD3 = i12;
            }
            return arrayList;
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer d(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("select COUNT(*) from AIGenerateTable where state = 'Generate' and delete_status != 1 AND cover_pic_path IS NOT NULL AND cover_pic_path != '' AND build_rearscreen = 1 AND state_extra_info LIKE '%\"PARAM_SUB_SCENE\":\"groupPhoto\"%'");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer e(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("select COUNT(*) from AIGenerateTable where state = 'Generate' and delete_status != 1  AND cover_pic_path IS NOT NULL AND cover_pic_path != '' AND build_rearscreen = 1");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer f(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("SELECT COUNT(*) FROM AIGenerateTable WHERE build_rearscreen = 1");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ AIWallpaperBean g(String str, i2.c cVar) {
        AIWallpaperBean aIWallpaperBean;
        i2.f fVarK0 = cVar.K0("SELECT * FROM AIGenerateTable WHERE biz_id= ?");
        try {
            if (str == null) {
                fVarK0.f(1);
            } else {
                fVarK0.T0(1, str);
            }
            int iD = r.d(fVarK0, AiPetProvider.f145503f);
            int iD2 = r.d(fVarK0, "biz_id");
            int iD3 = r.d(fVarK0, "cover_pic_path");
            int iD4 = r.d(fVarK0, q.L0);
            int iD5 = r.d(fVarK0, "task_id");
            int iD6 = r.d(fVarK0, "aes_key");
            int iD7 = r.d(fVarK0, "state");
            int iD8 = r.d(fVarK0, "state_extra_info");
            int iD9 = r.d(fVarK0, "create_time");
            int iD10 = r.d(fVarK0, "update_time");
            int iD11 = r.d(fVarK0, "source_type");
            int iD12 = r.d(fVarK0, "preview_Path");
            int iD13 = r.d(fVarK0, "download_path");
            int iD14 = r.d(fVarK0, "pre_fds_signature_url");
            int iD15 = r.d(fVarK0, "delete_status");
            int iD16 = r.d(fVarK0, "video_info_extra");
            int iD17 = r.d(fVarK0, com.android.thememanager.basemodule.analysis.i.f58345n9);
            int iD18 = r.d(fVarK0, "build_rearscreen");
            int iD19 = r.d(fVarK0, "mtz_url");
            int iD20 = r.d(fVarK0, "mtz_local_url");
            int iD21 = r.d(fVarK0, "generated_content_type");
            int iD22 = r.d(fVarK0, "style_id");
            int iD23 = r.d(fVarK0, "style_pic_down_path");
            if (fVarK0.I0()) {
                aIWallpaperBean = new AIWallpaperBean(fVarK0.isNull(iD) ? null : fVarK0.P1(iD));
                if (fVarK0.isNull(iD2)) {
                    aIWallpaperBean.bizId = null;
                } else {
                    aIWallpaperBean.bizId = fVarK0.P1(iD2);
                }
                if (fVarK0.isNull(iD3)) {
                    aIWallpaperBean.coverPicPath = null;
                } else {
                    aIWallpaperBean.coverPicPath = fVarK0.P1(iD3);
                }
                if (fVarK0.isNull(iD4)) {
                    aIWallpaperBean.videoPath = null;
                } else {
                    aIWallpaperBean.videoPath = fVarK0.P1(iD4);
                }
                if (fVarK0.isNull(iD5)) {
                    aIWallpaperBean.taskId = null;
                } else {
                    aIWallpaperBean.taskId = fVarK0.P1(iD5);
                }
                if (fVarK0.isNull(iD6)) {
                    aIWallpaperBean.aesKey = null;
                } else {
                    aIWallpaperBean.aesKey = fVarK0.P1(iD6);
                }
                if (fVarK0.isNull(iD7)) {
                    aIWallpaperBean.state = null;
                } else {
                    aIWallpaperBean.state = fVarK0.P1(iD7);
                }
                if (fVarK0.isNull(iD8)) {
                    aIWallpaperBean.stateExtraInfo = null;
                } else {
                    aIWallpaperBean.stateExtraInfo = fVarK0.P1(iD8);
                }
                aIWallpaperBean.createTime = fVarK0.getLong(iD9);
                aIWallpaperBean.updateTime = fVarK0.getLong(iD10);
                aIWallpaperBean.sourceType = (int) fVarK0.getLong(iD11);
                if (fVarK0.isNull(iD12)) {
                    aIWallpaperBean.videoPreviewPath = null;
                } else {
                    aIWallpaperBean.videoPreviewPath = fVarK0.P1(iD12);
                }
                if (fVarK0.isNull(iD13)) {
                    aIWallpaperBean.videoDownloadPath = null;
                } else {
                    aIWallpaperBean.videoDownloadPath = fVarK0.P1(iD13);
                }
                if (fVarK0.isNull(iD14)) {
                    aIWallpaperBean.preFdsSignatureUrl = null;
                } else {
                    aIWallpaperBean.preFdsSignatureUrl = fVarK0.P1(iD14);
                }
                aIWallpaperBean.deleteStatus = (int) fVarK0.getLong(iD15);
                if (fVarK0.isNull(iD16)) {
                    aIWallpaperBean.videoInfoExtra = null;
                } else {
                    aIWallpaperBean.videoInfoExtra = fVarK0.P1(iD16);
                }
                aIWallpaperBean.taskStatus = (int) fVarK0.getLong(iD17);
                aIWallpaperBean.buildRearScreen = (int) fVarK0.getLong(iD18);
                if (fVarK0.isNull(iD19)) {
                    aIWallpaperBean.mtzUrl = null;
                } else {
                    aIWallpaperBean.mtzUrl = fVarK0.P1(iD19);
                }
                if (fVarK0.isNull(iD20)) {
                    aIWallpaperBean.mtzLocalUrl = null;
                } else {
                    aIWallpaperBean.mtzLocalUrl = fVarK0.P1(iD20);
                }
                aIWallpaperBean.generatedContentType = (int) fVarK0.getLong(iD21);
                if (fVarK0.isNull(iD22)) {
                    aIWallpaperBean.styleId = null;
                } else {
                    aIWallpaperBean.styleId = fVarK0.P1(iD22);
                }
                if (fVarK0.isNull(iD23)) {
                    aIWallpaperBean.stylePicDownloadPath = null;
                } else {
                    aIWallpaperBean.stylePicDownloadPath = fVarK0.P1(iD23);
                }
            } else {
                aIWallpaperBean = null;
            }
            fVarK0.close();
            return aIWallpaperBean;
        } catch (Throwable th) {
            fVarK0.close();
            throw th;
        }
    }

    @o0
    public static List<Class<?>> getRequiredConverters() {
        MethodRecorder.i(4597);
        List<Class<?>> list = Collections.EMPTY_LIST;
        MethodRecorder.o(4597);
        return list;
    }

    public static /* synthetic */ Integer h(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("SELECT COUNT(*) FROM AIGenerateTable");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer i(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("select COUNT(*) from AIGenerateTable where state = 'Generate' and delete_status != 1 AND cover_pic_path IS NOT NULL AND cover_pic_path != '' AND build_rearscreen = 1");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer j(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("select COUNT(*) from AIGenerateTable where state = 'Generate' and delete_status != 1 AND cover_pic_path IS NOT NULL AND cover_pic_path != '' AND build_rearscreen = 0");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ List k(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("SELECT * FROM AIGenerateTable  WHERE delete_status!=1 AND cover_pic_path IS NOT NULL AND cover_pic_path != '' ORDER BY create_time DESC");
        try {
            int iD = r.d(fVarK0, AiPetProvider.f145503f);
            int iD2 = r.d(fVarK0, "biz_id");
            int iD3 = r.d(fVarK0, "cover_pic_path");
            int iD4 = r.d(fVarK0, q.L0);
            int iD5 = r.d(fVarK0, "task_id");
            int iD6 = r.d(fVarK0, "aes_key");
            int iD7 = r.d(fVarK0, "state");
            int iD8 = r.d(fVarK0, "state_extra_info");
            int iD9 = r.d(fVarK0, "create_time");
            int iD10 = r.d(fVarK0, "update_time");
            int iD11 = r.d(fVarK0, "source_type");
            int iD12 = r.d(fVarK0, "preview_Path");
            int iD13 = r.d(fVarK0, "download_path");
            int iD14 = r.d(fVarK0, "pre_fds_signature_url");
            int iD15 = r.d(fVarK0, "delete_status");
            int iD16 = r.d(fVarK0, "video_info_extra");
            int iD17 = r.d(fVarK0, com.android.thememanager.basemodule.analysis.i.f58345n9);
            int iD18 = r.d(fVarK0, "build_rearscreen");
            int iD19 = r.d(fVarK0, "mtz_url");
            int iD20 = r.d(fVarK0, "mtz_local_url");
            int iD21 = r.d(fVarK0, "generated_content_type");
            int iD22 = r.d(fVarK0, "style_id");
            int iD23 = r.d(fVarK0, "style_pic_down_path");
            ArrayList arrayList = new ArrayList();
            while (fVarK0.I0()) {
                ArrayList arrayList2 = arrayList;
                int i10 = iD;
                AIWallpaperBean aIWallpaperBean = new AIWallpaperBean(fVarK0.isNull(iD) ? null : fVarK0.P1(iD));
                if (fVarK0.isNull(iD2)) {
                    aIWallpaperBean.bizId = null;
                } else {
                    aIWallpaperBean.bizId = fVarK0.P1(iD2);
                }
                if (fVarK0.isNull(iD3)) {
                    aIWallpaperBean.coverPicPath = null;
                } else {
                    aIWallpaperBean.coverPicPath = fVarK0.P1(iD3);
                }
                if (fVarK0.isNull(iD4)) {
                    aIWallpaperBean.videoPath = null;
                } else {
                    aIWallpaperBean.videoPath = fVarK0.P1(iD4);
                }
                if (fVarK0.isNull(iD5)) {
                    aIWallpaperBean.taskId = null;
                } else {
                    aIWallpaperBean.taskId = fVarK0.P1(iD5);
                }
                if (fVarK0.isNull(iD6)) {
                    aIWallpaperBean.aesKey = null;
                } else {
                    aIWallpaperBean.aesKey = fVarK0.P1(iD6);
                }
                if (fVarK0.isNull(iD7)) {
                    aIWallpaperBean.state = null;
                } else {
                    aIWallpaperBean.state = fVarK0.P1(iD7);
                }
                if (fVarK0.isNull(iD8)) {
                    aIWallpaperBean.stateExtraInfo = null;
                } else {
                    aIWallpaperBean.stateExtraInfo = fVarK0.P1(iD8);
                }
                int i11 = iD2;
                int i12 = iD3;
                aIWallpaperBean.createTime = fVarK0.getLong(iD9);
                aIWallpaperBean.updateTime = fVarK0.getLong(iD10);
                aIWallpaperBean.sourceType = (int) fVarK0.getLong(iD11);
                if (fVarK0.isNull(iD12)) {
                    aIWallpaperBean.videoPreviewPath = null;
                } else {
                    aIWallpaperBean.videoPreviewPath = fVarK0.P1(iD12);
                }
                if (fVarK0.isNull(iD13)) {
                    aIWallpaperBean.videoDownloadPath = null;
                } else {
                    aIWallpaperBean.videoDownloadPath = fVarK0.P1(iD13);
                }
                if (fVarK0.isNull(iD14)) {
                    aIWallpaperBean.preFdsSignatureUrl = null;
                } else {
                    aIWallpaperBean.preFdsSignatureUrl = fVarK0.P1(iD14);
                }
                int i13 = iD15;
                int i14 = iD4;
                aIWallpaperBean.deleteStatus = (int) fVarK0.getLong(i13);
                int i15 = iD16;
                if (fVarK0.isNull(i15)) {
                    aIWallpaperBean.videoInfoExtra = null;
                } else {
                    aIWallpaperBean.videoInfoExtra = fVarK0.P1(i15);
                }
                int i16 = iD17;
                aIWallpaperBean.taskStatus = (int) fVarK0.getLong(i16);
                int i17 = iD18;
                aIWallpaperBean.buildRearScreen = (int) fVarK0.getLong(i17);
                int i18 = iD19;
                if (fVarK0.isNull(i18)) {
                    aIWallpaperBean.mtzUrl = null;
                } else {
                    aIWallpaperBean.mtzUrl = fVarK0.P1(i18);
                }
                int i19 = iD20;
                if (fVarK0.isNull(i19)) {
                    aIWallpaperBean.mtzLocalUrl = null;
                } else {
                    aIWallpaperBean.mtzLocalUrl = fVarK0.P1(i19);
                }
                int i20 = iD21;
                aIWallpaperBean.generatedContentType = (int) fVarK0.getLong(i20);
                int i21 = iD22;
                if (fVarK0.isNull(i21)) {
                    aIWallpaperBean.styleId = null;
                } else {
                    aIWallpaperBean.styleId = fVarK0.P1(i21);
                }
                int i22 = iD23;
                if (fVarK0.isNull(i22)) {
                    aIWallpaperBean.stylePicDownloadPath = null;
                } else {
                    aIWallpaperBean.stylePicDownloadPath = fVarK0.P1(i22);
                }
                arrayList2.add(aIWallpaperBean);
                arrayList = arrayList2;
                iD2 = i11;
                iD23 = i22;
                iD = i10;
                iD4 = i14;
                iD15 = i13;
                iD16 = i15;
                iD17 = i16;
                iD18 = i17;
                iD19 = i18;
                iD20 = i19;
                iD21 = i20;
                iD22 = i21;
                iD3 = i12;
            }
            return arrayList;
        } finally {
            fVarK0.close();
        }
    }

    public static /* synthetic */ Integer l(i2.c cVar) {
        i2.f fVarK0 = cVar.K0("select COUNT(*) from AIGenerateTable where state = 'Generate' and delete_status != 1 AND cover_pic_path IS NOT NULL AND cover_pic_path != ''");
        try {
            return Integer.valueOf(fVarK0.I0() ? (int) fVarK0.getLong(0) : 0);
        } finally {
            fVarK0.close();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object lambda$deleteAIGenerate$1(AIWallpaperBean aIWallpaperBean, i2.c cVar) {
        this.__deleteAdapterOfAIWallpaperBean.handle(cVar, aIWallpaperBean);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object lambda$insertAIGenerate$0(AIWallpaperBean aIWallpaperBean, i2.c cVar) {
        this.__insertAdapterOfAIWallpaperBean.insert(cVar, aIWallpaperBean);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Integer lambda$updateAIGenerate$2(AIWallpaperBean aIWallpaperBean, i2.c cVar) {
        return Integer.valueOf(this.__updateAdapterOfAIWallpaperBean.handle(cVar, aIWallpaperBean));
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public void deleteAIGenerate(final AIWallpaperBean aiWallpaperBean) {
        MethodRecorder.i(4585);
        androidx.room.util.c.h(this.__db, false, true, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.d
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return this.f58078a.lambda$deleteAIGenerate$1(aiWallpaperBean, (i2.c) obj);
            }
        });
        MethodRecorder.o(4585);
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public void insertAIGenerate(final AIWallpaperBean aiWallpaperBean) {
        MethodRecorder.i(4584);
        androidx.room.util.c.h(this.__db, false, true, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.j
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return this.f58080a.lambda$insertAIGenerate$0(aiWallpaperBean, (i2.c) obj);
            }
        });
        MethodRecorder.o(4584);
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryAIGenerateCount() {
        MethodRecorder.i(4589);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.c
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.h((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4589);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public AIWallpaperBean queryAIGenerateData(final String bizId) {
        MethodRecorder.i(4591);
        AIWallpaperBean aIWallpaperBean = (AIWallpaperBean) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.b
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.g(bizId, (i2.c) obj);
            }
        });
        MethodRecorder.o(4591);
        return aIWallpaperBean;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryAIMtzGenerateCount() {
        MethodRecorder.i(4590);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.f
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.f((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4590);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public List<AIWallpaperBean> queryAllAIGenerate() {
        MethodRecorder.i(4587);
        List<AIWallpaperBean> list = (List) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.h
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.b((i2.c) obj);
            }
        });
        MethodRecorder.o(4587);
        return list;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public List<AIWallpaperBean> queryAllAIGenerateNotDelete() {
        MethodRecorder.i(4588);
        List<AIWallpaperBean> list = (List) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.k
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.k((i2.c) obj);
            }
        });
        MethodRecorder.o(4588);
        return list;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryGeneratingCount() {
        MethodRecorder.i(4595);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.i
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.l((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4595);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryGeneratingGeneralAICount() {
        MethodRecorder.i(4592);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.e
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.j((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4592);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryGeneratingGroupPhotoCount() {
        MethodRecorder.i(4594);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.l
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.d((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4594);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryGeneratingMtzCount() {
        MethodRecorder.i(4596);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.g
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.i((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4596);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int queryGeneratingRearAICount() {
        MethodRecorder.i(4593);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, true, false, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.a
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return AIGenerateDao_Impl.e((i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4593);
        return iIntValue;
    }

    @Override // com.android.thememanager.basemodule.ai.db.AIGenerateDao
    public int updateAIGenerate(final AIWallpaperBean aiWallpaperBean) {
        MethodRecorder.i(4586);
        int iIntValue = ((Integer) androidx.room.util.c.h(this.__db, false, true, new Function1() { // from class: com.android.thememanager.basemodule.ai.db.m
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return this.f58082a.lambda$updateAIGenerate$2(aiWallpaperBean, (i2.c) obj);
            }
        })).intValue();
        MethodRecorder.o(4586);
        return iIntValue;
    }
}
