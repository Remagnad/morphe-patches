.class public final Li8/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final e:Li8/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Li8/u;

    invoke-direct {v0}, Li8/u;-><init>()V

    sput-object v0, Li8/u;->e:Li8/u;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "WallpaperInfoProvider"

    return-object p0
.end method
