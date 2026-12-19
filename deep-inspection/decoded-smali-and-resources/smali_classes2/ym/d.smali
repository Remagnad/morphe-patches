.class public abstract Lym/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lym/c;

.field public static final h:Lym/d;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lym/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lym/c;-><init>(I)V

    sput-object v0, Lym/d;->e:Lym/c;

    sget-object v0, Lpm/c;->a:Lpm/b;

    invoke-virtual {v0}, Lpm/b;->b()Lym/d;

    move-result-object v0

    sput-object v0, Lym/d;->h:Lym/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method
