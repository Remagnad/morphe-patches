.class public final Lcom/honeyspace/sdk/FinderScreen$Normal;
.super Lcom/honeyspace/sdk/FinderScreen;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/NormalMode;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/FinderScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Normal"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/FinderScreen$Normal;

    invoke-direct {v0}, Lcom/honeyspace/sdk/FinderScreen$Normal;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/honeyspace/sdk/FinderScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;ILkotlin/jvm/internal/f;)V

    return-void
.end method
