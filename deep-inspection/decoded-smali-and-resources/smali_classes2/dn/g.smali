.class public abstract Ldn/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ldn/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ldn/f;

    const-string v1, "[\\x00-\\x20]*[+-]?(NaN|Infinity|((((\\p{Digit}+)(\\.)?((\\p{Digit}+)?)([eE][+-]?(\\p{Digit}+))?)|(\\.((\\p{Digit}+))([eE][+-]?(\\p{Digit}+))?)|(((0[xX](\\p{XDigit}+)(\\.)?)|(0[xX](\\p{XDigit}+)?(\\.)(\\p{XDigit}+)))[pP][+-]?(\\p{Digit}+)))[fFdD]?))[\\x00-\\x20]*"

    invoke-direct {v0, v1}, Ldn/f;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldn/g;->a:Ldn/f;

    return-void
.end method
