.class public Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NodeHit"
.end annotation


# instance fields
.field public bounds:Landroid/graphics/Rect;

.field public className:Ljava/lang/String;

.field public clickable:Z

.field public desc:Ljava/lang/String;

.field public editable:Z

.field public label:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field public role:Ljava/lang/String;

.field public selector:Ljava/lang/String;

.field public sensitive:Z

.field public text:Ljava/lang/String;

.field public viewId:Ljava/lang/String;

.field public windowTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    .line 63
    const-string v0, ""

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    .line 64
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    .line 65
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    .line 66
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->viewId:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->className:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->packageName:Ljava/lang/String;

    .line 71
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->windowTitle:Ljava/lang/String;

    return-void
.end method
