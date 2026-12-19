.class public abstract Lp7/b;
.super Lg/b;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lg/b;-><init>()V

    const-string v0, "CharMatcher.none()"

    iput-object v0, p0, Lp7/b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp7/b;->a:Ljava/lang/String;

    return-object p0
.end method
