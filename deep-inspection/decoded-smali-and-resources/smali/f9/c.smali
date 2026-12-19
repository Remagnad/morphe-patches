.class public final Lf9/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final e:Lf9/c;

.field public static h:Lcom/android/vending/appdiscoveryservice/IAppDiscoveryService;

.field public static i:Lg9/i0;

.field public static j:J

.field public static k:Ljava/lang/String;

.field public static final l:Lf9/b;

.field public static final m:Lf9/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lf9/c;

    invoke-direct {v0}, Lf9/c;-><init>()V

    sput-object v0, Lf9/c;->e:Lf9/c;

    new-instance v0, Lf9/b;

    invoke-direct {v0}, Lf9/b;-><init>()V

    sput-object v0, Lf9/c;->l:Lf9/b;

    new-instance v0, Lf9/a;

    invoke-direct {v0}, Lf9/a;-><init>()V

    sput-object v0, Lf9/c;->m:Lf9/a;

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

    const-string p0, "AppDiscoveryManager"

    return-object p0
.end method
