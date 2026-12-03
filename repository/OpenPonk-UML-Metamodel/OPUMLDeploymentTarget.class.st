"
A deployment target is the location for a deployed artifact.
"
Class {
	#name : 'OPUMLDeploymentTarget',
	#superclass : 'OPUMLElement',
	#instVars : [
		'deployments'
	],
	#category : 'OpenPonk-UML-Metamodel-Deployments',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Deployments'
}

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'operations - stubs' }
OPUMLDeploymentTarget >> deployedElementStub [
	"Derivation for DeploymentTarget::/deployedElement"
	
	"{OCL} result = (deployment.deployedArtifact->select(oclIsKindOf(Artifact))->collect(oclAsType(Artifact).manifestation)->collect(utilizedElement)->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLDeploymentTarget >> deployedElements [
	"The set of elements that are manifested in an Artifact that is involved in Deployment to a DeploymentTarget."
	^ #(  )
]

{ #category : 'accessing' }
OPUMLDeploymentTarget >> deployments [
	"The set of Deployments for a DeploymentTarget."
	^ deployments ifNil: [ deployments := (OPUMLToManyLinks on: self identity opposite: #location:) slotSelector: #deployments; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLDeploymentTarget >> deployments: aDeployment [
	"The set of Deployments for a DeploymentTarget."
	self deployments replaceAllWith: aDeployment
]

{ #category : 'initialization' }
OPUMLDeploymentTarget >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #NamedElement.
	}
]

{ #category : 'initialization' }
OPUMLDeploymentTarget >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DeploymentTarget put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLDeploymentTarget >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self deployments do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLDeploymentTarget >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
