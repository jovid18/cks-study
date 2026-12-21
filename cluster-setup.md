# 클러스터 설치 순서

강의 30:12~33:05에서 VM 2대에 쿠버네티스를 설치하는 순서다. 스크립트는 GitHub `killer-sh/cks-course-environment`의 `cluster-setup/latest/`에 있다.

## master

```bash
gcloud compute ssh cks-master
sudo -i
bash <(curl -s https://raw.githubusercontent.com/killer-sh/cks-course-environment/master/cluster-setup/latest/install_master.sh)
```

- 스크립트가 containerd, kubeadm, kubelet, kubectl 같은 패키지를 설치하고 `kubeadm init`을 실행한다.
- CNI로 weave-net을 설치한다.
- 끝나면 마지막에 "COMMAND TO ADD A WORKER NODE" 아래에 `kubeadm join ...` 명령이 나온다. 이 명령을 복사해 둔다.

## worker

```bash
gcloud compute ssh cks-worker
sudo -i
bash <(curl -s https://raw.githubusercontent.com/killer-sh/cks-course-environment/master/cluster-setup/latest/install_worker.sh)
```

- 스크립트가 끝나면 master에서 복사한 `kubeadm join ...`을 worker에서 실행한다.
- join 명령을 잃어버렸으면 master에서 `kubeadm token create --print-join-command --ttl 0`으로 다시 만든다.

## 확인 (master)

```bash
k get node      # cks-master, cks-worker 둘 다 Ready
k get pod -A    # kube-system의 coredns, etcd, apiserver, weave-net 등이 Running
```

강의 화면의 버전은 v1.19.3이다. 지금 `latest` 스크립트는 더 새 버전을 설치할 수 있다.

## 우리 환경에서 다른 점

- 존을 지정해야 할 수 있다: `gcloud compute ssh cks-master --zone asia-northeast3-a`. 강의는 기본 존이 잡혀 있어서 생략했다.
- 강의 VM은 Ubuntu 18.04이고, 우리는 24.04다.
