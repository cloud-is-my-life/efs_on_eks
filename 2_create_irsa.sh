eksctl utils associate-iam-oidc-provider \
    --cluster adorable-gopher-1775088244 \
    --region ap-northeast-2 \
    --approve

eksctl create iamserviceaccount \
    --name efs-csi-controller-sa \
    --namespace kube-system \
    --cluster adorable-gopher-1775088244 \
    --region ap-northeast-2 \
    --role-name AmazonEKS_EFS_CSI_DriverRole \
    --attach-policy-arn arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy \
    --approve