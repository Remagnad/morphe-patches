.class public final Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;
.super Lcom/honeyspace/sdk/HomeScreen;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ApplicationLaunch"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$ApplicationLaunch;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/HomeScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V

    return-void
.end method
