# worktree
```

```

# github push
```
if u amend on a pulled node, this cause difference between loacl node and remmote node, and which cause push error in future.
```

# 关于remote
```
假若hub上有 A B两个分支, 但是本地有 A B C
现在要push c, 如果没有设置相关的auto, push c的时候会错误, 需要使用 set-upstream选项
```

```
github有一个默认分支的功能, 这个不是git的功能 主要影响的是clone和pull, 可以在setting里进行修改.
```

# SSH 和 HTTP

```
remote目前还是使用SSH比较方便. HTTP的认证需要额外的令牌
```

# fork
```
在没有进行fork的情况下 想要提交到自己的remote, 那么就需要对git里的remote进行设置, 设置为是自己的远程仓库, 那么把原作者的提交删除 只留下自己的提交的分支, 不然在push到自己的仓库的时候, 会报错: 找不到老分支的一些匹对信息, 所以直接开自己的分支, 然后del原作者的提交
```

# diff
```
在lazygit里查看两个提交之间的diff
```