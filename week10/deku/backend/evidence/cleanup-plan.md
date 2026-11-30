# AWS 리소스 정리 계획

- 배포 리전: ap-northeast-2 (서울)
- MovieLog EC2: i-06ecae306a25f66ed (t3.micro)
- MovieLog RDS: movielog-week10-20261130 (MySQL db.t4g.micro, 20 GiB, 비공개)
- 과제 캡처와 제출 확인 후 EC2를 중지하고 RDS를 중지한다. 중지 중에도 스토리지 요금은 남을 수 있다.
- 최종 보관이 불필요하면 EC2·RDS와 남은 볼륨·스냅샷을 삭제하고, MovieLog 전용 보안 그룹·서브넷 그룹·추가 서브넷·SSH 키를 정리한다.
- HabitGarden 프로젝트의 기존 EC2는 건드리지 않는다.
- 정리 전 AWS Billing/Cost Explorer에서 예상·누적 비용을 확인한다.
