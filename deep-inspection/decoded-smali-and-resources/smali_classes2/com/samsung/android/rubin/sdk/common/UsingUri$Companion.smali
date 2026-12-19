.class public final Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/UsingUri;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;

.field private static final NOT_USING_URI:Landroid/net/Uri;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;->$$INSTANCE:Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;

    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    const-string v1, "EMPTY"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;->NOT_USING_URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getNOT_USING_URI()Landroid/net/Uri;
    .locals 0

    sget-object p0, Lcom/samsung/android/rubin/sdk/common/UsingUri$Companion;->NOT_USING_URI:Landroid/net/Uri;

    return-object p0
.end method
