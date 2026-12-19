.class public final Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/fence/ContextFenceContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Authority"
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.samsung.android.rubin.fence"

.field public static final INSTANCE:Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;

.field private static final uri:Landroid/net/Uri;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;

    invoke-direct {v0}, Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;->INSTANCE:Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;

    const-string v0, "content://com.samsung.android.rubin.fence"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "parse(\"content://$AUTHORITY\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;->uri:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getUri()Landroid/net/Uri;
    .locals 0

    sget-object p0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Authority;->uri:Landroid/net/Uri;

    return-object p0
.end method
