.class public final Lim/d;
.super Lim/i;
.source "SourceFile"


# static fields
.field public static final c:Lim/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lim/d;

    invoke-direct {v0}, Lim/d;-><init>()V

    sput-object v0, Lim/d;->c:Lim/d;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Lim/j;->a:Lim/j;

    invoke-direct {p0, v0}, Lim/i;-><init>(Lim/j;)V

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    const-string p0, "BlankSpan"

    return-object p0
.end method
