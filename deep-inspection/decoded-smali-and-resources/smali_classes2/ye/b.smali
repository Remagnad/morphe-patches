.class public final Lye/b;
.super Lye/g;
.source "SourceFile"


# instance fields
.field public final a:Lye/a;


# direct methods
.method public constructor <init>(Lye/a;)V
    .locals 0

    invoke-direct {p0}, Lye/g;-><init>()V

    iput-object p1, p0, Lye/b;->a:Lye/a;

    return-void
.end method


# virtual methods
.method public final a()Lye/a;
    .locals 0

    iget-object p0, p0, Lye/b;->a:Lye/a;

    return-object p0
.end method
