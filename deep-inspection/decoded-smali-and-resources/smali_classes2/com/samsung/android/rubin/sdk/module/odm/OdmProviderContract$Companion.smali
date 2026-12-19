.class public final Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAUTHORITY_URI()Landroid/net/Uri;
    .locals 0

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/odm/OdmProviderContract;->access$getAUTHORITY_URI$cp()Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method
