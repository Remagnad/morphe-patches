.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;,
        Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$OdmResult;,
        Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Model;,
        Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$WorkHistory;,
        Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Feedback;
    }
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.samsung.android.rubin.odm"

.field private static final AUTHORITY_URI:Landroid/net/Uri;

.field public static final Companion:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;

.field public static final PATH_ODM_FEEDBACK:Ljava/lang/String; = "feedback"

.field public static final PATH_ODM_MODEL:Ljava/lang/String; = "model"

.field public static final PATH_ODM_RESULT:Ljava/lang/String; = "result"

.field public static final PATH_ODM_WORK_HISTORY:Ljava/lang/String; = "workhistory"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;->Companion:Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;

    const-string v0, "content://com.samsung.android.rubin.odm"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "parse(\"content://$AUTHORITY\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;->AUTHORITY_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAUTHORITY_URI$cp()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;->AUTHORITY_URI:Landroid/net/Uri;

    return-object v0
.end method
